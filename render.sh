set -e
ls src/index.ts projects/snow-upward/final.json public/audio/snow-upward.wav
npx remotion browser ensure
npx remotion render src/index.ts Final out/snow-falls-upward.mp4 \
  --props=projects/snow-upward/final.json \
  --gl=swangle --crf=16 --concurrency=4 --timeout=300000
