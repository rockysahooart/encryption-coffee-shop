#!/usr/bin/env bash
# Build the deployed files: compile app.tsx and inline everything into
# ../film/index.html (the film, at /film/), then publish the guided story
# ../three/index.html as the site root ../index.html.
# Run it from anywhere; it cd's to its own directory.
set -e
cd "$(dirname "$0")"
npx --yes esbuild@0.28.2 app.tsx --jsx=transform --format=iife --target=es2019 --minify --outfile=app.js --log-level=warning
# the stylesheet is minified on the way in (whitespace, comments, shorter colours); cascade order is kept
npx --yes esbuild@0.28.2 styles.css --minify --outfile=styles.min.css --log-level=warning
python3 assemble.py
cp ../three/index.html ../index.html
echo "root index.html = three/index.html (the guided story)"
