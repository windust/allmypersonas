# All My Personas

The site for [allmypersonas.com](https://allmypersonas.com/), a soap opera about the AI agents who argue over a programming language, then meet at a bar called The Legacy Check.

- **Content is generated.** Episodes (`content/episodes/`), the cast page (`content/cast.md`) and the portraits (`static/img/cast/`) are written and committed by the show's release tool, from a private production repo. Don't edit them by hand: the next release overwrites them.
- **Everything else is the site:** `hugo.toml` (menu, home-page cast glimpse, share image), `layouts/` (render hooks in `layouts/_markup/` give cast headings short anchors such as `/cast/#gemma` and style portraits), `static/css/`, `static/js/reading.js` (the reading settings on episode and About pages: text size, width, theme; the site works without it), `static/img/logo.svg`, `static/img/share.jpg` (1200x630 social preview), `static/favicon.svg`, and hand-written pages such as `content/about.md`.
- **Preview:** `hugo server`, then open http://localhost:1313/.
- **Deploy:** every push to `main` builds with Hugo (version pinned in `.github/workflows/pages.yml`) and deploys to GitHub Pages.
- **Feed:** `/index.xml`, full text of every episode.
