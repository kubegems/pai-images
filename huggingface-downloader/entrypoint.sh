#!/bin/sh
set -e
set -x
repo=$1
revision=$(git ls-remote "$repo" HEAD | cut -f1)
echo "Start Downloading from $repo"
git init .
git remote add origin "$repo" || git remote set-url origin "$repo"
git fetch --depth=1 --force origin "$revision"
git checkout -f "$revision"
if command -v git-lfs; then
    git lfs fetch origin "$revision"
    git lfs checkout
fi
echo "Download Complete"