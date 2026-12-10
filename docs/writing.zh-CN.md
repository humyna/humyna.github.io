# 写作和发布

## 新建文章

```bash
scripts/new-post.sh 文章名 "标题"         # 只建英文
scripts/new-post.sh 文章名 "标题" --zh    # 同时建中文
```

- 每篇文章一个文件夹：`content/posts/日期-文章名/`，英文写在 `index.md`，中文写在 `index.zh-cn.md`。
- 只有中文的文章只会出现在中文站。需要英文版时补一个 `index.md`。
- 图片放在同一个文件夹，用 `![说明](图片.png)` 引用。
- 代码和配置文件用代码块，并写上语言，比如 `java`、`yaml`、`bash`。
- 分类从这几个里选：`AI Agents`、`Backend`、`Engineering Practice`、`Notes`、`Archive`。标签可以随意写。
- 新文章默认是草稿（`draft: true`），写好后删掉这一行。

## 中文加粗

标点放在星号外面：写 `**标题**：正文`，不要写 `**标题：**正文`，否则加粗不生效。

## 嵌入 X 帖子

从帖子链接里取出账号和 ID，在文章里写：

```text
{{< x user="RealHumyna" id="帖子ID" >}}
```

## 发布

```bash
git add -A
git commit -m "post: 标题"
git push
```

大约一两分钟后上线，进度在仓库的 Actions 页里看。

## 隐私检查

每次提交都会自动检查。不想出现在网站上的词（公司名、旧邮箱等）放在 `~/.config/humyna-site/deny-terms.txt`，一行一个。这个文件只在本机，不进仓库。

## 换头像

用正方形照片（至少 512×512）替换 `assets/img/avatar.png`，提交推送后首页和关于页一起更新。
