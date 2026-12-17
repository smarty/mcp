#!/usr/bin/env bash
# Sets or checks the version in every manifest in this repository.
#
#   scripts/set-version.sh 1.2.0     Write 1.2.0 to every manifest.
#   scripts/set-version.sh --check   Fail if the manifests do not agree.
#
# This file holds the only list of the manifests that carry a version.
set -euo pipefail

cd "$(dirname "$0")/.."

files=(
  plugin.json
  server.json
  .claude-plugin/plugin.json
  .codex-plugin/plugin.json
  .grok-plugin/plugin.json
  kimi.plugin.json
  lhm.plugin.json
)

# The form that every version must have.
pattern='^[0-9]+\.[0-9]+\.[0-9]+$'

check() {
  local expected actual status=0
  if ! expected=$(jq -er '.version | strings' "${files[0]}"); then
    echo "::error file=${files[0]}::No version found"
    return 1
  fi
  if ! [[ $expected =~ $pattern ]]; then
    echo "::error file=${files[0]}::Version \"$expected\" does not have the form 1.2.3"
    return 1
  fi
  for file in "${files[@]}"; do
    if ! actual=$(jq -er '.version | strings' "$file"); then
      echo "::error file=$file::No version found"
      status=1
    elif [ "$actual" != "$expected" ]; then
      echo "::error file=$file::Version is $actual, but ${files[0]} has $expected"
      status=1
    fi
  done
  [ "$status" -eq 0 ] && echo "All manifests are at version $expected."
  return "$status"
}

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <version> | --check" >&2
  exit 2
fi

if [ "$1" = "--check" ]; then
  check
  exit
fi

version=$1
if ! [[ $version =~ $pattern ]]; then
  echo "The version must have the form 1.2.3. You gave: $version" >&2
  exit 2
fi

# Examine every file before the first write, so that a failure changes nothing.
for file in "${files[@]}"; do
  count=$(grep -c '^  "version": "' "$file" || true)
  if [ "$count" -ne 1 ]; then
    echo "$file: expected one top-level version line, found $count" >&2
    exit 1
  fi
done

for file in "${files[@]}"; do
  # Replace the value in place to keep the layout of the file.
  VERSION=$version perl -pi -e 's/^(  "version": ")[^"]*(")/$1$ENV{VERSION}$2/' "$file"
done

check
