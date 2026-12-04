# Deployment

The production site is built by Cloudflare Workers Builds and deployed as a static-asset Worker.

## Cloudflare Workers Builds configuration

Use the repository root as the project directory and configure:

| Setting | Value |
| --- | --- |
| Build command | `bash scripts/cloudflare-build.sh` |
| Deploy command | `npx --yes wrangler@4 deploy --config wrangler.toml` |
| `HUGO_VERSION` | `0.170.1` |
| `GO_VERSION` | `1.27.4` |

The build script validates Hugo’s version, downloads Go modules and the theme, stages the original Markdown download files, and writes the static site to `public/`. Wrangler’s assets configuration points at that directory.

## Domains and static assets

`wrangler.toml` configures the `legal.lbenicio.dev` custom domain, disables `workers.dev` and preview URLs, and serves `public/`. Cloudflare’s `drop-trailing-slash` HTML handling preserves the existing document URL style without requiring a client-side router.

The Worker contains no application API or runtime JavaScript. Cloudflare serves the files produced during the Hugo build.

## Local production build

With Hugo `0.170.1` and Go `1.27.4` installed, run:

```sh
go mod download
hugo mod get
bash scripts/cloudflare-build.sh
```

The generated site is in the ignored `public/` directory. To preview content during development, run `bash scripts/dev.sh`.
