# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]


## [1.3.0] - 2026-12-06

### Added

- Expose lightweight `/health`, `/health/ping`, and `/health/version` endpoints.
- Keep the version endpoint synchronized when preparing semantic releases.
- Expose each legal document's Markdown source as an alternate format and localized link.

### Changed

- Document the Google Ads measurement tag used by the Hugo sites in all privacy policy translations.
- Replaced the Next.js client-rendered site with multilingual static Hugo pages while retaining the existing English document and Markdown download routes.
- Replaced the React theme controls with CSS system color preference and a small local stylesheet.
- Moved production builds to Cloudflare Workers Builds and removed the Node.js application toolchain.

### Removed

- Removed the obsolete Docker/Nginx and GHCR deployment path and the Node.js test workflow; Cloudflare Workers Builds is the production build and deployment path.

## [1.2.4] - 2026-11-11

### Changed

- Bump the patch release version to `1.2.4`.

## [1.2.3] - 2026-10-31

### Fixed

- Fixed the GHCR container build by using Node 24, the production build script, and lockfile-based installation.
- Separated main-branch image tags from release tags to prevent two workflows from racing on `latest` and version tags.

## [1.2.2] - 2026-10-31

### Added
- Initial project setup.

### Changed

- Bumped the project patch version to `1.2.2`.
- Routed AWS deployment through GitHub’s `production` environment, restricted to the `main` branch.

## [1.2.1] - 2026-10-16

### Changed

- Replaced the GitHub Pages deployment with the existing AWS S3 and CloudFront stack.
- Resolved deployment resources from CloudFormation outputs and aligned the AWS scripts with the live `legal` stack.

## [v1.0.1]

### Fixed
- Fixed a bug that caused the application to crash on startup.

## [v1.1.1]

### Added
- Added a new feature that allows users to export data to CSV format.

### Changed
- Updated the user interface to improve usability.
