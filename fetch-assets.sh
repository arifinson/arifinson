#!/usr/bin/env bash
# Downloads every image the README uses from your site into ./assets
# Run from the repo folder:  bash fetch-assets.sh
base="https://arifiinson.is-cool.dev/assets"
files="photo.png
logos/an-nur-logo.png logos/telosforge.png logos/nexblox-logo.png logos/pubgm.jpg
icons/html.svg icons/css.svg icons/javascript.svg icons/typescript.svg
icons/react.svg icons/nodejs.svg icons/nextjs.svg icons/vercel.svg
icons/supabase.svg icons/convex.svg icons/aws.svg icons/polar.svg
icons/roblox-studio.svg"
for f in $files; do
  mkdir -p "assets/$(dirname "$f")"
  if curl -fsSL "$base/$f" -o "assets/$f"; then echo "ok   $f"; else echo "FAIL $f"; fi
done
