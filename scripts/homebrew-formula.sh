#!/usr/bin/env bash
set -euo pipefail

version=$(jq -er '.version' dist/metadata.json)
[[ $version =~ ^[0-9][0-9A-Za-z.+-]*$ ]] || { echo "Invalid release version" >&2; exit 1; }
archive="gh-router-$version.tar.gz"
checksum=$(awk -v file="$archive" '$2 == file { print $1 }' dist/checksums.txt)
[[ $checksum =~ ^[0-9a-f]{64}$ ]] || { echo "Missing or invalid checksum for $archive" >&2; exit 1; }
printf '%s  %s\n' "$checksum" "dist/$archive" | shasum -a 256 -c - >&2

sed -e "s/@VERSION@/$version/g" -e "s/@SHA256@/$checksum/g" packaging/gh-router.rb.in
