#!/usr/bin/env bash
set -e

echo "Node version:"
node -v
echo "NPM version:"
npm -v

# If the project has a build step, try it (non-fatal if missing)
if npm run | grep -qE '^  build'; then
  echo "Running npm run build ..."
  npm run build || echo "Build step failed or not required; continuing."
fi

# Common ways to start a Node bot:
try_start() {
  cmd="$1"
  echo "Trying: $cmd"
  bash -lc "$cmd"
}

# Prefer the project-defined start
if npm run | grep -qE '^  start'; then
  try_start "npm run start"
  exit $?
fi

# Fallbacks
try_start "node ." || try_start "node index.js" || try_start "node main.js" || try_start "node src/index.js" || try_start "node app.js"
