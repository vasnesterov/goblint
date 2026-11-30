#!/usr/bin/env bash
# Prepare the four real programs (Tasks 2 and 3): pigz, axel, wrk and ag (the_silver_searcher).
# For each program:
#   1. clone the pinned upstream commit into third_party/real/<prog>;
#   2. build it inside Docker (image race-build) twice:
#        a ThreadSanitizer build  -> data/real/<prog>/tsan/<binary>
#        a normal build under bear -> data/real/<prog>/plain/<binary> and <source tree>/compile_commands.json
# The source tree is mounted at /src/<prog> in every container, so the paths in compile_commands.json and in
# ThreadSanitizer reports always read /src/<prog>/... . After a run the tree holds the normal build
# (config.h, generated files), which is what Goblint needs.
#
# Usage: bench/real.sh [prog...]        (default: all four)
#        FORCE=1 bench/real.sh ...       (rebuild even if up to date)
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
UP=$ROOT/third_party/real
OUT=$ROOT/data/real
IMAGE=race-build
JOBS=${JOBS:-6}
BUILD_TIMEOUT=${BUILD_TIMEOUT:-2400}   # seconds, enforced inside the container

declare -A REPO=(
  [pigz]=https://github.com/madler/pigz
  [axel]=https://github.com/axel-download-accelerator/axel
  [wrk]=https://github.com/wg/wrk
  [ag]=https://github.com/ggreer/the_silver_searcher
)
# Pinned commits: the latest release tag, or master where it has meaningful commits after the tag.
declare -A SHA=(
  [pigz]=fe4894f57739e3039a2ffc2a2a360d35e19bacbe                 # tag v2.8 (= master HEAD)
  [axel]=dc10ba0c8f8d804c1568df5dba3cdd6fa89572b1                 # master HEAD, 44 commits after v2.17.14
  [wrk]=a211dd5a7050b1f9e8a9870b95513060e72ac4a0                  # tag 4.2.0 (= master HEAD)
  [ag]=a61f1780b64266587e7bc30f0f5f71c6cca97c0f  # master HEAD, after 2.2.0
)
declare -A BIN=([pigz]=pigz [axel]=axel [wrk]=wrk [ag]=ag)

TSAN='-fsanitize=thread -g -O1 -fno-omit-frame-pointer'

# ---- per-project build recipes (run inside the container, cwd=/src/<prog>) ----
# Each recipe: TSan build first, then `git clean`, then the plain build under bear,
# so the tree left behind matches compile_commands.json.
read -r -d '' RECIPE_pigz <<'EOF' || true
git clean -fdxq
make -j$JOBS CFLAGS="-Wall -Wextra -Wno-unknown-pragmas -Wcast-qual $TSAN" LDFLAGS="-fsanitize=thread -g"
install -D -m755 pigz /out/tsan/pigz
git clean -fdxq
bear --output /src/pigz/compile_commands.json -- make -j$JOBS
install -D -m755 pigz /out/plain/pigz
EOF

read -r -d '' RECIPE_ag <<'EOF' || true
git clean -fdxq
./autogen.sh
./configure CFLAGS="$TSAN" LDFLAGS="-fsanitize=thread"
make -j$JOBS
install -D -m755 ag /out/tsan/ag
git clean -fdxq
./autogen.sh
./configure
bear --output /src/ag/compile_commands.json -- make -j$JOBS
install -D -m755 ag /out/plain/ag
EOF

# axel's configure.ac uses AX_IS_RELEASE([git-directory]): in a git checkout it is a
# "development" build and AX_COMPILER_FLAGS turns warnings into errors. --disable-Werror
# keeps the default warning set but not -Werror (TSan adds e.g. -Wtsan diagnostics).
read -r -d '' RECIPE_axel <<'EOF' || true
git clean -fdxq
autoreconf -fi
./configure --with-ssl --disable-Werror CFLAGS="$TSAN" LDFLAGS="-fsanitize=thread"
make -j$JOBS
install -D -m755 axel /out/tsan/axel
git clean -fdxq
autoreconf -fi
./configure --with-ssl --disable-Werror
bear --output /src/axel/compile_commands.json -- make -j$JOBS
install -D -m755 axel /out/plain/axel
EOF

# wrk builds its bundled LuaJIT 2.1 and OpenSSL 1.1.1i into obj/ (static). These
# dependencies are built once, without sanitizer flags and outside bear, and reused by
# both builds; only wrk's own src/*.c are instrumented / recorded. CFLAGS/LDFLAGS are
# passed through the environment because the Makefile appends with `+=` (a command-line
# CFLAGS=... would replace -std=c99 -I obj/include ...).
read -r -d '' RECIPE_wrk <<'EOF' || true
if [ ! -f obj/lib/libluajit-5.1.a ] || [ ! -f obj/lib/libssl.a ]; then
  git clean -fdxq
  make -j$JOBS obj/lib/libluajit-5.1.a
  make -j$JOBS obj/lib/libssl.a
fi
clean_wrk() { rm -f wrk compile_commands.json obj/*.o obj/bytecode.c; }
clean_wrk
CFLAGS="$TSAN" LDFLAGS="-fsanitize=thread -g" make -j$JOBS
install -D -m755 wrk /out/tsan/wrk
clean_wrk
bear --output /src/wrk/compile_commands.json -- make -j$JOBS
install -D -m755 wrk /out/plain/wrk
EOF

docker image inspect $IMAGE >/dev/null 2>&1 || "$ROOT/bench/images.sh" >/dev/null

SELF_HASH=$(sha256sum "$0" "$ROOT/docker/build.Dockerfile" | sha256sum | cut -c1-16)
progs=("$@"); [ ${#progs[@]} -gt 0 ] || progs=(pigz axel wrk ag)
mkdir -p "$UP" "$OUT"
rc=0
for p in "${progs[@]}"; do
  [ -n "${SHA[$p]:-}" ] || { echo "unknown project: $p"; exit 2; }
  src=$UP/$p; out=$OUT/$p; b=${BIN[$p]}
  # ---- sources ----
  [ -d "$src/.git" ] || git clone -q "${REPO[$p]}" "$src"
  git -C "$src" cat-file -e "${SHA[$p]}^{commit}" 2>/dev/null || git -C "$src" fetch -q --tags origin
  if [ "$(git -C "$src" rev-parse HEAD)" != "${SHA[$p]}" ]; then
    git -C "$src" checkout -q --detach "${SHA[$p]}"
    rm -f "$out/.stamp"
  fi
  stamp="${SHA[$p]} $SELF_HASH"
  if [ "${FORCE:-0}" != 1 ] && [ "$(cat "$out/.stamp" 2>/dev/null)" = "$stamp" ] \
     && [ -x "$out/plain/$b" ] && [ -x "$out/tsan/$b" ] && [ -s "$src/compile_commands.json" ]; then
    echo "$p: up to date (${SHA[$p]:0:12})"; continue
  fi
  # ---- build ----
  mkdir -p "$out/plain" "$out/tsan"; rm -f "$out/.stamp" "$out/plain/$b" "$out/tsan/$b"
  recipe_var=RECIPE_$p
  name=race-build-$p
  docker rm -f "$name" >/dev/null 2>&1 || true
  echo "$p: building (log: data/real/$p/build.log)"
  # seccomp=unconfined + setarch -R: configure runs TSan-built test programs, and TSan on
  # this kernel needs ASLR disabled ("unexpected memory mapping" otherwise).
  if docker run --rm --name "$name" --cpu-shares 128 -u "$(id -u):$(id -g)" --security-opt seccomp=unconfined \
       -e JOBS="$JOBS" -e TSAN="$TSAN" \
       -v "$src":/src/$p -v "$out":/out -w /src/$p $IMAGE \
       timeout "$BUILD_TIMEOUT" setarch -R bash -c "set -ex; ${!recipe_var}" >"$out/build.log" 2>&1; then
    n=$(python3 -c 'import json,sys; print(len(json.load(open(sys.argv[1]))))' "$src/compile_commands.json")
    echo "$stamp" >"$out/.stamp"
    echo "$p: OK (${SHA[$p]:0:12}; plain+tsan built; compile_commands.json: $n entries)"
  else
    echo "$p: FAIL (see $out/build.log)"; tail -5 "$out/build.log"; rc=1
  fi
done

# ---- items: what every system gets ----
python3 - "$ROOT" "${progs[@]}" <<'PY'
import json, pathlib, sys
root, progs = pathlib.Path(sys.argv[1]), sys.argv[2:]
binary = {"pigz": "pigz", "axel": "axel", "wrk": "wrk", "ag": "ag"}
libs = {"pigz": ["zlib"], "axel": [], "wrk": [], "ag": ["zlib", "pcre", "liblzma"]}
for p in progs:
    d = root / "data/real/items" / p
    d.mkdir(parents=True, exist_ok=True)
    item = {"id": p, "kind": "project", "src": f"third_party/real/{p}", "mount": f"/src/{p}",
            "goblint_input": "compile_commands.json", "goblint_libs": libs[p], "binary": binary[p],
            "tsan_dir": f"data/real/{p}/tsan", "plain_dir": f"data/real/{p}/plain", "run_args": ""}
    (d / "item.json").write_text(json.dumps(item, indent=1) + "\n")
PY
exit $rc
