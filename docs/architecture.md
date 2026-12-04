# Architecture

The legal site is a static Hugo application. Hugo builds every localized page ahead of time; the Cloudflare Worker serves the resulting HTML, CSS, and Markdown files as static assets.

## Build flow

1. `hugo.toml` configures the shared theme module, language content directories, output formats, and production analytics.
2. Markdown documents in `content/{language}/docs/` provide each page’s body and front matter.
3. Hugo renders the pages and produces an HTML page, a Markdown alternate, sitemap, and 404 page.
4. `scripts/sync-markdown-sources.sh` stages the original Markdown files under `static/content/{language}/`. This preserves the existing source-download paths without maintaining duplicate content.
5. Cloudflare Workers Builds runs `scripts/cloudflare-build.sh`; Wrangler deploys the generated `public/` directory.

The rendered application does not include Next.js, React, hydration, client-side document fetching, or a custom JavaScript bundle. Google Analytics is loaded only in production and honors Do Not Track.

## Localization and URLs

English is the default language and keeps the existing `/docs/{slug}` routes. Spanish pages use `/es/docs/{slug}` and Brazilian Portuguese pages use `/pt-br/docs/{slug}`. Matching filenames across language directories let Hugo connect translations and provide language-switch links to the equivalent page.

Markdown downloads retain the existing path pattern `/content/{language}/{slug}.md`; the build stages those files from the canonical `content/` sources.

## Styling and browser behavior

The site uses a small local CSS file and system fonts. Light and dark colors follow `prefers-color-scheme`, with no client-side theme switcher or external font request. The document navigation and language links are normal HTML links, so browser history, reloads, and sharing work without application JavaScript.

## Security and privacy

- No server-side application runtime or database is required.
- Markdown rendering keeps Goldmark’s unsafe raw HTML option disabled.
- The Hugo build is pinned to the version configured for Cloudflare Workers Builds.
- Production analytics is disabled for visitors whose browser sends Do Not Track.
- The Cloudflare Worker exposes only the configured custom domain; Workers.dev and preview URLs are disabled.
