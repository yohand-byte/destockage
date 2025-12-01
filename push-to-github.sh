#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/yohand-byte/destockage.git"
BRANCH="main"

cd "$(dirname "$0")"

git status --short

git remote | grep -q origin || git remote add origin "$REPO_URL"

git push -u origin "$BRANCH"
