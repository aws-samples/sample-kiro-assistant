#!/usr/bin/env bash
set -euo pipefail

# Transpile TypeScript
./node_modules/.bin/tsc --project src/electron/tsconfig.json
mkdir -p dist-electron/shared
cp src/shared/models.json dist-electron/shared/models.json

# Launch Electron with increased V8 heap limit
export NODE_ENV=development
export NODE_OPTIONS="--max-old-space-size=4096"
exec ./node_modules/.bin/electron .
