# tec.zoio.info

Source of my personal site and blog. Built with [Hugo](https://gohugo.io/) and the
[Blowfish](https://blowfish.page/) theme, deployed to GitHub Pages by GitHub Actions.

## Clone

```bash
git clone --recurse-submodules https://github.com/humyna/humyna.github.io.git
```

## Write a post / 写文章

```bash
scripts/new-post.sh my-post-slug "Post title"          # English only
scripts/new-post.sh my-post-slug "Post title" --zh     # plus a Chinese version
```

- Each post is a folder: `content/posts/<date>-<slug>/index.md` (Chinese: `index.zh-cn.md`).
- Images go in the same folder: `![alt text](chart.png)`.
- Code and config files: fenced code blocks with a language, such as `java`, `yaml` or `bash`.
- Categories: `AI Agents`, `Backend`, `Engineering Practice`, `Notes`, `Archive`. Tags are free-form.
- New posts start as `draft: true`. Remove that line when the post is ready.
- Embed an X post: `{{< x user="RealHumyna" id="1234567890" >}}` (both values come from the post URL).
  It renders as a static card, without loading X's scripts.

每篇文章是一个文件夹，图片放在同一个文件夹里；新文章默认是草稿，写好后删掉 `draft: true` 再提交。
中文加粗时把标点放在星号外面：写 `**标题**：正文`，不要写 `**标题：**正文`，否则加粗不生效。

## Publish / 发布

```bash
git add -A
git commit -m "post: <title>"
git push
```

GitHub Actions builds and deploys the site in a minute or two (see the Actions tab).

## Preview locally (optional) / 本地预览（可选）

Needs Hugo extended 0.162 or later.

```bash
hugo server -D    # then open http://localhost:1313
```

## Update the theme / 更新主题

```bash
git submodule update --remote --merge themes/blowfish
```

## Privacy check / 隐私检查

Every commit runs `scripts/privacy-check.sh` through `.githooks/pre-commit`. It blocks email
addresses, phone and ID numbers, WeChat account handles, images with GPS metadata, and any private term
listed in `~/.config/humyna-site/deny-terms.txt` (kept outside the repo).

After a fresh clone, turn the hook on once:

```bash
git config core.hooksPath .githooks
```
