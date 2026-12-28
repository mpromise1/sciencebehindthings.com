#!/usr/bin/env bash
set -euo pipefail

# Usage: ./build_video.sh <base_name> <ClassName> [quality]
# Example: ./build_video.sh u01_v02_variable_accel Unit01VariableAcceleration
# Optional 3rd argument: l = low (480p15 preview), h = high (1080p60 default)
# RUN in terminal: chmod +x build_video.sh
# How to use it for a fast 5-second sync test (480p15): Add l at the end:
#                                  ./build_video.sh u01_v02_variable_accel Unit01VariableAcceleration l
# How to use it for the final 1080p60 HD master: Omit the l (defaults to 1080p60 and automatically opens the finished video in QuickTime when done):bash
#                                    ./build_video.sh u01_v02_variable_accel Unit01VariableAcceleration

if [ $# -lt 2 ]; then
  echo "Usage: ./build_video.sh <base_name> <ClassName> [l|h]"
  exit 1
fi

BASE_NAME="$1"
CLASS_NAME="$2"
QUALITY="${3:-h}"

PY_FILE="${BASE_NAME}.py"
WAV_FILE="${BASE_NAME}_audio.wav"
OUT_DIR="finished_videos"
OUT_FILE="${OUT_DIR}/${BASE_NAME}_final.mp4"

if [ ! -f "$PY_FILE" ]; then
  echo "❌ Error: Python file '$PY_FILE' not found."
  exit 1
fi

if [ ! -f "$WAV_FILE" ]; then
  echo "❌ Error: GarageBand audio file '$WAV_FILE' not found."
  exit 1
fi

if [ "$QUALITY" = "l" ]; then
  RES_FOLDER="480p15"
  MANIM_FLAG="-ql"
else
  RES_FOLDER="1080p60"
  MANIM_FLAG="-qh"
fi

RAW_VIDEO="media/videos/${BASE_NAME}/${RES_FOLDER}/${CLASS_NAME}.mp4"

echo "🎬 Step 1/2: Rendering ${PY_FILE} (${RES_FOLDER})..."
manim "$MANIM_FLAG" "$PY_FILE" "$CLASS_NAME"

mkdir -p "$OUT_DIR"

echo "🔊 Step 2/2: Normalizing audio (-16 LUFS) and merging into ${OUT_FILE}..."
ffmpeg -y -i "$RAW_VIDEO" -i "$WAV_FILE" \
  -c:v copy \
  -af "loudnorm=I=-16:TP=-1.5:LRA=11" \
  -c:a aac -b:a 320k -ar 48000 \
  -shortest "$OUT_FILE"

echo "✅ Done! YouTube & Payhip ready file saved to: ${OUT_FILE}"
open "$OUT_FILE"
