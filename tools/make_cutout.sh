#!/usr/bin/env bash
# Build a transparent cut-out of the presenter from a footage clip and its matte.
#   footage.mp4   your talking-head shot (9:16)
#   matte.mp4     a black/white matte of the same length and size (white = presenter)
# Writes presenter_cutout.webm (VP9 with alpha), which the templates layer over their
# big "behind the head" words. Usage: tools/make_cutout.sh footage.mp4 matte.mp4 out.webm
set -euo pipefail
if [ $# -ne 3 ]; then echo "usage: $0 footage.mp4 matte.mp4 out.webm" >&2; exit 2; fi
ffmpeg -v error -y -i "$1" -i "$2" \
  -filter_complex "[1:v]format=gray,scale=iw:ih[m];[0:v][m]alphamerge,format=yuva420p[v]" \
  -map "[v]" -an -c:v libvpx-vp9 -pix_fmt yuva420p -b:v 0 -crf 30 -row-mt 1 -auto-alt-ref 0 "$3"
echo "wrote $3"
