#!/usr/bin/env bash
# Build the three Docker images the other scripts use. Needs network access (base images, apt, GitHub).
#   race-goblint  Goblint v2.9.0 (pinned by digest) + library headers
#   race-build    compilers, ThreadSanitizer, build tools; also the sandbox for running tests
#   race-tools    race-build + AFL++ and rr: the sandbox for Task 3 test scripts; see systems/llmfree.py
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
docker build -q --force-rm -t race-goblint -f "$ROOT/docker/goblint.Dockerfile" "$ROOT/docker"
docker build -q --force-rm -t race-build   -f "$ROOT/docker/build.Dockerfile"   "$ROOT/docker"
docker build -q --force-rm -t race-tools   -f "$ROOT/docker/tools.Dockerfile"   "$ROOT/docker"
