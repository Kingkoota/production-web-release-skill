# Production Web Release Skill (`production-web-release`)

A professional Manus agent skill for executing production-grade web application hardening, automated release bundling, test suite verification, artifact timestamping, and enterprise delivery manifest generation.

## Features

- **Production Readiness Audit:** Verifies TypeScript type safety, test suite coverage, database schema synchronization, and environment variable security.
- **Automated Release Pipeline:** Bundles automated checks, build compilation, and tarball archiving into a single executable script (`scripts/release-pipeline.sh`).
- **Standardized Deliverables:** Generates structured Markdown delivery manifests (`templates/delivery_manifest_template.md`).
- **CI/CD Validation:** Automated GitHub Actions workflow ensures skill structure integrity and validation on every push.

## Usage

Place this skill in your Manus agent skills directory (`/home/ubuntu/skills/production-web-release`) or invoke it directly within your deployment workflows.
