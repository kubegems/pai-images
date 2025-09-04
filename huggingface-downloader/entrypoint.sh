#!/bin/sh
set -e
set -x
repo=$1
revision=$(git ls-remote "$repo" HEAD | cut -f1)
echo "Start Downloading from $repo"

# it make git config access $HOME/.gitconfig, but in some env, $HOME is not writable
# so we set HOME to /tmp
export HOME=/tmp

git config --global --add safe.directory "$PWD"
git init .
git remote add origin "$repo" || git remote set-url origin "$repo"
git fetch --depth=1 --force origin "$revision"
# remove .git/index.lock if it exists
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