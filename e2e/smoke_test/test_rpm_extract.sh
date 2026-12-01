#!/bin/bash
set -euo pipefail

TREE_BIN="$1"
UNIT_TEST_BIN="$2"

echo "Checking tree binary: ${TREE_BIN}"
if [[ ! -f "${TREE_BIN}" ]]; then
  echo "Error: tree binary '${TREE_BIN}' does not exist or is not a file" >&2
  exit 1
fi
if [[ ! -x "${TREE_BIN}" ]]; then
  echo "Error: tree binary '${TREE_BIN}' is not executable" >&2
  exit 1
fi
ACTUAL_TREE=$(readlink "${TREE_BIN}" || echo "${TREE_BIN}")
if [[ -L "${ACTUAL_TREE}" ]]; then
  echo "Error: extracted artifact '${ACTUAL_TREE}' is a symlink, expected regular file" >&2
  exit 1
fi

"${UNIT_TEST_BIN}"
