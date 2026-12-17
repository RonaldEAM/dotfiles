#!/bin/sh
# Run the headless smoke test against every fixture. Exit 1 if any fails.
cd "$(dirname "$0")/fixtures" || exit 1
rc=0
for f in sample.ts sample.lua sample.py sample.go plain.log; do
  NVIM_APPNAME=nvim-kickstart nvim --headless "+luafile ../smoke.lua" "$f" || rc=1
  echo
done
exit $rc
