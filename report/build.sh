#!/usr/bin/env bash
# Build report/report.pdf.
# Uses latexmk from this machine if it is installed (see README.md for the packages), otherwise a TeX Live
# container built from docker/latex.Dockerfile (about 4 GB).
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT/report"
if command -v latexmk >/dev/null 2>&1; then
  latexmk -pdf -interaction=nonstopmode -halt-on-error report.tex >build.log 2>&1 || { tail -30 build.log; exit 1; }
else
  docker image inspect race-latex >/dev/null 2>&1 || docker build -q -t race-latex -f "$ROOT/docker/latex.Dockerfile" "$ROOT/docker"
  docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -v "$ROOT/report":/w -w /w race-latex \
    latexmk -pdf -interaction=nonstopmode -halt-on-error report.tex >build.log 2>&1 || { tail -30 build.log; exit 1; }
fi
echo "built $ROOT/report/report.pdf"
