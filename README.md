# homeles.github.io

Source for https://homeles.github.io, short posts about the tools I build and guides.

Built with [Hugo](https://gohugo.io) and deployed to GitHub Pages by [`.github/workflows/pages.yml`](.github/workflows/pages.yml). No theme, no JavaScript.

## Write a post

```bash
hugo new content posts/my-post/index.md   # creates a draft from archetypes/posts.md
hugo server -D                            # preview at http://localhost:1313, drafts included
scripts/check-prose.sh                    # same check CI runs
```

Put images next to `index.md` in the post folder and reference them by file name. Set `draft: false` and open a pull request. Merging to `main` publishes the post.

Read [WRITING.md](WRITING.md) before writing.

## Layout

| Path | Contents |
|---|---|
| `content/posts/` | Posts, one folder per post |
| `content/about.md` | About page |
| `layouts/` | HTML templates |
| `assets/css/` | Styles and code highlighting |
| `scripts/check-prose.sh` | Prose check run in CI |

You need Hugo 0.146 or later locally. CI pins the version in the workflow.
