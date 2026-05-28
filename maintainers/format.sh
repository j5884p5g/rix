#!/usr/bin/env bash

if ! type -p pre-commit &>/dev/null; then
  echo "format.sh: pre-commit not found. Please use \`nix develop -c ./maintainers/format.sh\`.";
  exit 1;
fi;

CONFIG="$_NIX_PRE_COMMIT_HOOKS_CONFIG"
if [ -f .pre-commit-config.yaml ]; then
  CONFIG=".pre-commit-config.yaml"
fi

if [ -z "$CONFIG" ]; then
  echo "format.sh: No pre-commit config found. Please use \`nix develop -c ./maintainers/format.sh\`.";
  exit 1;
fi;

while ! pre-commit run --config "$CONFIG" --all-files; do
    if [ "${1:-}" != "--until-stable" ]; then
        exit 1
    fi
done
