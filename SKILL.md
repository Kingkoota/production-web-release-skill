---
name: production-web-release
description: End-to-end framework for building, testing, validating, timestamping, and packaging production-grade web applications and multi-agent platforms. Use for production hardening, automated release pipelines, test suite validation, and creating enterprise delivery manifests.
---

# Production Web Release & Distribution Skill

This skill provides a standardized, rigorous workflow for transforming development-stage web applications and AI platforms into production-ready software packages with verified test suites, automated release pipelines, and formal delivery manifests.

## Core Workflow

When executing a production-grade release, follow this 5-stage pipeline:

1. **Production Readiness Audit** (`references/audit-checklist.md`)
   - Verify TypeScript type safety (`npx tsc --noEmit`).
   - Audit test coverage and ensure all integration and unit tests pass (`pnpm test --run`).
   - Inspect security headers, database schema synchronization, and environment variable bindings.

2. **Automated Release Pipeline Execution** (`scripts/release-pipeline.sh`)
   - Run system validation, dependency installation, database migration checks, build bundling, test verification, and artifact tarball creation.

3. **Artifact Packaging & Timestamping**
   - Package compiled assets (`dist/`, `server/`, `drizzle/`, config files) into a timestamped release tarball under `dist-package/`.

4. **Delivery Manifest Generation** (`templates/delivery_manifest_template.md`)
   - Produce a formal Markdown delivery manifest detailing architecture, environment requirements, installation steps, and compliance verification.

5. **Operator Handover**
   - Provide clear, actionable instructions for final deployment and operational monitoring.

## Bundled Resources

- **`scripts/release-pipeline.sh`**: Fully automated Bash script executing build, test, and tarball packaging.
- **`references/audit-checklist.md`**: Comprehensive checklist for security, performance, type safety, and test coverage.
- **`templates/delivery_manifest_template.md`**: Standardized enterprise release manifest template.
