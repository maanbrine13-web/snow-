#!/bin/bash
cd "$(dirname "$0")"
command -v node >/dev/null || { echo "Install Node.js (LTS) from https://nodejs.org first."; exit 1; }
npm install
npx remotion render src/index.ts Final out/snow-falls-upward.mp4 --props=projects/snow-upward/final.json --gl=angle --crf=16 --concurrency=2 --timeout=180000
echo "DONE: out/snow-falls-upward.mp4"
