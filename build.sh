#!/usr/bin/env bash
# Build the CV PDF locally: ./build.sh  ->  Jake_Sauter_CV.pdf
# Needs texlive with moderncv + lmodern, and fontawesome5 (installed in ~/texmf on the T730).
set -euo pipefail
cd "$(dirname "$0")"
out=$(mktemp -d)
pdflatex -interaction=nonstopmode -halt-on-error -output-directory "$out" main.tex >"$out/build.log" || { tail -30 "$out/build.log"; exit 1; }
cp "$out/main.pdf" Jake_Sauter_CV.pdf
rm -rf "$out"
echo "built Jake_Sauter_CV.pdf ($(pdfinfo Jake_Sauter_CV.pdf | awk '/Pages/{print $2}') pages)"
