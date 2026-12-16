# homeles.github.io

Source for https://homeles.github.io, short posts about the tools I build and guides.

Built with [Hugo](https://gohugo.io) and deployed to GitHub Pages by [`.github/workflows/pages.yml`](.github/workflows/pages.yml). No theme, no JavaScript.

## Write a post

```bash
hugo new content posts/my-post/index.md   # creates a draft from archetypes/posts.md
hugo server -D                            # preview at http://localhost:1313, drafts included
scripts/check-prose.sh                    # same check CI runs
```

Put images next to `index.md` in the post folder and reference them by file name. The home page card uses `cover.png` (1200×628, also the social preview), or the file named in `thumbnail:`, or the first PNG or JPEG in the folder. A post without images gets a colored panel with its first tag. Tags get a color from their name, so new tags need no setup. Set `draft: false` and open a pull request. Merging to `main` publishes the post.

## Preview a pull request

Each pull request from a branch in this repository gets a preview at `https://homeles.github.io/preview/pr-N/`. The workflow comments the link on the pull request and updates it on every push. The preview includes drafts and future-dated posts, shows a yellow banner, and has `noindex` so search engines skip it. Closing the pull request removes it.

Pages serves one site per repository, so every deployment rebuilds `main` and all open pull requests ([`scripts/build-pages.sh`](scripts/build-pages.sh)). A pull request that doesn't build loses its preview but doesn't block the others. Pull requests from forks get the check but no preview.

The previews are public to anyone who has the URL.

Read [WRITING.md](WRITING.md) before writing.

## Layout

| Path | Contents |
|---|---|
| `content/posts/` | Posts, one folder per post |
| `content/about.md` | About page |
| `layouts/` | HTML templates |
| `assets/css/` | Styles and code highlighting |
| `scripts/check-prose.sh` | Prose check run in CI |
| `scripts/build-pages.sh` | Builds production and the previews into one Pages site |

You need Hugo 0.146 or later locally. CI pins the version in the workflow.
