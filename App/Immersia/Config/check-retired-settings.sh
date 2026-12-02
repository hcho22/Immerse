#!/bin/sh
# Fails a build whose Server.local.xcconfig still sets the IMMERSE_* keys of the product's earlier name: they reach no
# code now, so the app would quietly be one with no server (the rename PRD, RN-13).
set -eu
retired=$(env | sed -n 's/^\(IMMERSE_[A-Z0-9_]*\)=.*/\1/p' | sort | tr '\n' ' ')
[ -z "$retired" ] || { echo "error: Config/Server.local.xcconfig sets retired keys: ${retired}- rename them IMMERSIA_*."; exit 1; }
