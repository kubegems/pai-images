#!/bin/sh
set -e
set -x
repo=$1


# cleanup() {
#   echo "task failed,start cleaning tmp file"
#   rm -rf .git
#   echo "clean finished"
# }
# trap cleanup ERR
revision=$(git ls-remote "$repo" HEAD | cut -f1)

export HOME=/tmp

echo "Start Downloading from $repo"
git config --global --add safe.directory "$PWD"
git init .
git remote add origin "$repo" || git remote set-url origin "$repo"
git fetch --depth=1 --force origin "$revision"
rm -f .git/index.lock
git checkout -f "$revision"
if command -v git-lfs; then
    git lfs fetch origin "$revision"
    git lfs checkout
fi
echo "Download Complete"
# Remove the .git directory to make it a clean copy without Git metadata
rm -rf .git

echo "Removed .git directory. The code is now a clean working copy."