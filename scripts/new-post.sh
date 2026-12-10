#!/usr/bin/env bash
# Create a new post folder with front matter. Works with macOS bash 3.2.
#   scripts/new-post.sh my-post-slug "Post title"          English only
#   scripts/new-post.sh my-post-slug "Post title" --zh     plus a Chinese version
set -eu

slug="${1:-}"
title="${2:-}"
zh="${3:-}"

if [ -z "${slug}" ]; then
  echo "usage: scripts/new-post.sh my-post-slug \"Post title\" [--zh]"
  exit 2
fi
case "${slug}" in
  *[!a-z0-9-]*)
    echo "slug: use lowercase letters, digits and - only"
    exit 2
    ;;
esac
if [ -z "${title}" ]; then
  title="${slug}"
fi

root="$(git rev-parse --show-toplevel)"
day="$(date +%Y-%m-%d)"
dir="${root}/content/posts/${day}-${slug}"
if [ -e "${dir}" ]; then
  echo "already exists: ${dir}"
  exit 1
fi
mkdir -p "${dir}"

cat > "${dir}/index.md" <<POST
---
title: "${title}"
date: ${day}
draft: true
summary: ""
categories: ["AI Agents"]   # one of: AI Agents, Backend, Engineering Practice, Notes, Archive
tags: []
---

Write here. Put images next to this file and use ![alt text](image.png).
POST

if [ "${zh}" = "--zh" ]; then
  cat > "${dir}/index.zh-cn.md" <<POST
---
title: "${title}"
date: ${day}
draft: true
summary: ""
categories: ["AI Agents"]
tags: []
---

在这里写正文。图片放在同一个文件夹，用 ![说明](image.png) 引用。
POST
fi

echo "created: ${dir}"
echo "when ready: remove 'draft: true', then commit and push."
