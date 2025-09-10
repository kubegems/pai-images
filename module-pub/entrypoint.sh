#!/bin/sh

set -e
set -x

repo=$1
branch=$2
dest=$3
force=$4
commit_info=$5

if [ -z "$repo" ]; then
    echo "Usage: $0 <repo> [branch] [dest] [commit_info]"
    exit 1
fi
if [ -z "$dest" ]; then
    dest=.
fi

if [ -z "$branch" ]; then
    branch="main"
fi

export HOME=/tmp

git config --global --add safe.directory "$dest"
git config --global user.email "xiaoshiai@xiaoshiai.cn"
git config --global user.name "xiaoshiai"
echo "Git initializing $dest"
echo "Pushing to $repo"
git init "$dest"
cd "$dest"
git remote add origin "$repo" || git remote set-url origin "$repo"
echo "Git adding $dest"
git add .
git commit -m "$commit_info"
if [ "$branch" != "master" ]; then
    git checkout -b "$branch"
fi

if [ "$force" == "true" ]; then
    echo "Force Pushing to $repo"
    git push -u origin "$branch" --force
else
    echo "Pushing to $repo"
    git push -u origin "$branch"
fi
rm -rf .git/
echo "Push Complete"
