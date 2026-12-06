# Legal Documents

**Current version:** `1.3.0`

This repository contains Leonardo Benicio’s legal documents for applications and services. Hugo renders the Markdown sources into a multilingual static website, served by a Cloudflare Worker at [legal.lbenicio.dev](https://legal.lbenicio.dev/).

## Features

- English, Spanish, and Brazilian Portuguese pages are generated as static HTML.
- Each language has shareable, language-specific URLs.
- Every document has an original Markdown download.
- The layout is responsive, keyboard accessible, and follows the visitor’s system light or dark preference.
- The deployed site has no React, Next.js, or client-side navigation runtime. Production Google Analytics is retained and respects Do Not Track.
- Cloudflare serves the generated files directly; the Worker does not run application code.

## Routes and content

English remains at the existing root paths. Spanish and Portuguese use language prefixes.

| Language | Homepage | Example document |
| --- | --- | --- |
| English | `/` | `/docs/privacy-policy` |
| Español | `/es/` | `/es/docs/privacy-policy` |
| Português (Brasil) | `/pt-br/` | `/pt-br/docs/privacy-policy` |

The documents are stored in `content/{language}/docs/`. The `pt-BR` directory name preserves the locale spelling used by the existing Markdown download routes; Hugo publishes those files at `/content/pt-BR/{slug}.md`. Add or edit the same filename in each language directory to keep translations connected.

Each document uses front matter for its title, summary, and card icon. The Markdown body is rendered directly into the page. UI labels are in `i18n/`.

## Local development

Install Hugo `0.170.1`, Go `1.27.4`, and the Hugo theme module specified in `go.mod`.

```sh
go mod download
hugo mod get
bash scripts/dev.sh
```

The development server is available at `http://localhost:1313/`. The script also stages canonical Markdown files at their compatibility download paths.

To build locally with the production settings:

```sh
bash scripts/cloudflare-build.sh
```

The output is written to the ignored `public/` directory. Hugo also generates the sitemap, 404 page, Markdown alternate outputs, and minified CSS.

## Cloudflare Workers Builds

The project uses Cloudflare Workers Builds to build and deploy from the repository root. Configure the Cloudflare project with:

- **Build command:** `bash scripts/cloudflare-build.sh`
- **Deploy command:** `npx --yes wrangler@4 deploy --config wrangler.toml`
- **Build variables:** `HUGO_VERSION=0.170.1` and `GO_VERSION=1.27.4`

`wrangler.toml` disables `workers.dev` and preview URLs and configures only the `legal.lbenicio.dev` custom domain. The build script checks the Hugo version, downloads the pinned Go modules, stages the original Markdown downloads, and builds into `public/` before Wrangler uploads the static assets.

## Project layout

```text
assets/css/            Small site stylesheet
content/{en,es,pt-BR}/  Localized Markdown pages
i18n/                  Translated interface labels
layouts/               Static Hugo templates and partials
scripts/               Cloudflare build, local dev, Markdown staging
static/                Static source assets, including the 500 page
hugo.toml              Hugo site and language configuration
wrangler.toml           Cloudflare Worker static asset configuration
```

## License

The project is licensed under GPL-3.0-only. See [LICENSE.txt](LICENSE.txt).
