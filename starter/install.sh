#!/bin/sh
set -eu

revision=6071154586f8b26786dc789a303e7a99119f6e21
sha256=d3c483107c48bf2acd2336b41a4bea58ec76ed920df6b6d4e0aa596ca6bf0491
mkdir "$1"
cd "$1"
curl -fsSL "https://codeload.github.com/to11ai/nigel/tar.gz/$revision" -o nigel.tar.gz
echo "$sha256  nigel.tar.gz" | sha256sum -c -
tar -xzf nigel.tar.gz --strip-components=1 \
  "nigel-$revision/LICENSE" "nigel-$revision/package.json" \
  "nigel-$revision/pnpm-lock.yaml" "nigel-$revision/pnpm-workspace.yaml" \
  "nigel-$revision/packages/engine/package.json" \
  "nigel-$revision/packages/engine/bin" "nigel-$revision/packages/engine/src"
pnpm install --prod --frozen-lockfile --ignore-scripts
ln -s packages/engine/bin/nigel.mjs nigel
