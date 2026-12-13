# All My Personas

The site for [allmypersonas.com](https://allmypersonas.com/), a soap opera about the AI agents who argue over a programming language, then meet at a bar called The Legacy Check.

- **Content is generated.** Episodes (`content/episodes/`), the cast page (`content/cast.md`) and the portraits (`static/img/cast/`) are written and committed by the show's release tool, from a private production repo. Don't edit them by hand: the next release overwrites them.
- **Everything else is the site:** `hugo.toml`, `layouts/`, `static/css/`.
- **Preview:** `hugo server`, then open http://localhost:1313/.
- **Deploy:** every push to `main` builds with Hugo (version pinned in `.github/workflows/pages.yml`) and deploys to GitHub Pages.
- **Feed:** `/index.xml`, full text of every episode.
