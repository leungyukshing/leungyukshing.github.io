#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)

docker run --rm --init \
  --volume "$repo_root:/source:ro" \
  --workdir /tmp \
  node:14-bullseye \
  sh -c '
    set -eu
    mkdir workspace
    tar -C /source \
      --exclude=./.git \
      --exclude=./node_modules \
      --exclude=./public \
      --exclude=./db.json \
      --exclude=./.deploy_git \
      -cf - . | tar -C workspace -xf -
    cd workspace
    npm install
    npm run build
  '
