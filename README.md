# tec.zoio.info

Source for my personal site: a portfolio, and a blog about backend architecture and engineering with AI agents.

**Live site:** https://tec.zoio.info · [中文版](https://tec.zoio.info/zh-cn/)

## What's on the site

- **About me** and **Projects**: who I am and what I'm building, with real numbers.
- **Blog**: posts in English and Chinese, grouped by category and tag, with code highlighting, search, comments and a share-to-X button.
- **Archive**: a few older Java posts, kept with their original dates.

## How it's built

- [Hugo](https://gohugo.io/) with the [Blowfish](https://blowfish.page/) theme. The theme is a git submodule in `themes/blowfish` and is never edited; everything site-specific lives outside it.
- Comments use [giscus](https://giscus.app/) and are stored in this repository's Discussions.
- X posts are embedded with Hugo's built-in `x` shortcode in simple mode, so no X scripts load for visitors.
- Every push to `main` is built and deployed to GitHub Pages by GitHub Actions (`.github/workflows/hugo.yaml`).
- A pre-commit hook (`scripts/privacy-check.sh`) blocks email addresses, phone and ID numbers, WeChat account handles, images with GPS data, and any term from a private list kept outside the repo.

## Layout

```text
content/
  about/            About me (index.md, index.zh-cn.md)
  projects/         one folder per project
  posts/            one folder per post: index.md, index.zh-cn.md, images
config/_default/    site, language, menu and theme settings
layouts/            profile card shortcode, giscus partial
assets/             logo, avatar, custom CSS
static/             favicons and web manifest
scripts/            new-post.sh, privacy-check.sh
docs/               writing notes
```

## Working on it

```bash
git clone --recurse-submodules https://github.com/humyna/humyna.github.io.git
cd humyna.github.io
git config core.hooksPath .githooks             # turn on the privacy check
scripts/new-post.sh my-post "Post title" --zh   # new post, English and Chinese
hugo server -D                                  # optional preview, needs Hugo extended 0.162+
```

To publish, commit and push to `main`. To update the theme:

```bash
git submodule update --remote --merge themes/blowfish
```

Writing notes (in Chinese): [docs/writing.zh-CN.md](docs/writing.zh-CN.md)

## Content

Posts and pages © Finn. Please ask before republishing them.
