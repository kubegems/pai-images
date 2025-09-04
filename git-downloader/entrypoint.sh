#!/bin/sh

set -e
set -x

repo=$1
revision=$2
dest=$3

if [ -z "$repo" ]; then
    echo "Usage: $0 <repo> [revision] [dest]"
    exit 1
fi
if [ -z "$revision" ]; then
    revision=$(git ls-remote "$repo" HEAD | head -n 1 | cut -f1 | head -n 1)
else
    revision=$(git ls-remote "$repo" "$revision" | cut -f1)
fi
if [ -z "$dest" ]; then
    dest=.
fi

# it make git config access $HOME/.gitconfig, but in some env, $HOME is not writable
# so we set HOME to /tmp
export HOME=/tmp

git config --global --add safe.directory "$dest"
echo "Downloading $repo#$revision to $dest"
git init "$dest"
cd "$dest"
git remote add origin "$repo" || git remote set-url origin "$repo"
git fetch --depth 1 --force origin "$revision" 
# remove .git/index.lock if it exists
rm -f .git/index.lock
git checkout -f "$revision"
if command -v git-lfs; then
    git lfs fetch origin "$revision"
    git lfs checkout
fi