---
name: production-web-release
description: End-to-end framework for building, testing, validating, timestamping, and packaging production-grade web applications and multi-agent platforms. Use for production hardening, automated release pipelines, test suite validation, error handling, rollback strategies, and creating enterprise delivery manifests.
---

# Production Web Release & Distribution Skill

This skill provides a standardized, rigorous workflow for transforming development-stage web applications and AI platforms into production-ready software packages with verified test suites, automated release pipelines, formal delivery manifests, and enterprise-grade error-handling and rollback protocols.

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

## Error-Handling Protocols & Rollback Strategies

To ensure zero-downtime reliability and safe deployments, adhere to these operational safety protocols:

### 1. Failure Classification & Retry Limits
- **Type-Check Failures:** If `npx tsc --noEmit` fails, inspect diagnostic errors, apply precise TypeScript fixes, and re-run. Do not bypass type checking with `--skipLibCheck` unless third-party library constraints dictate it.
- **Test Failures:** If `pnpm test --run` fails, isolate failing specs, inspect test logs in `.manus-logs/` or terminal output, rectify code logic, and re-execute. Maximum automatic retry attempts: 2.
- **Build / Packaging Failures:** If asset bundling or tarball generation fails, clean cache directories (`pnpm store prune` or `rm -rf node_modules/.vite`) and rebuild.

### 2. Safe Rollback Procedures
- **Pre-Release Checkpoints:** Always capture a verified project checkpoint (`webdev_save_checkpoint`) or Git commit before initiating a release build.
- **Database Rollback Safety:** Database schema migrations must be additive where possible. If a migration failure corrupts database state, use `webdev_rollback_checkpoint` to restore the last stable snapshot immediately. Never execute destructive SQL commands (`DROP TABLE`, `TRUNCATE`) in production without an explicit backup.
- **Deployment Reversion:** If a newly deployed artifact exhibits runtime errors or degraded health checks, immediately revert traffic to the previous version tag (`git checkout <stable-tag>` or rollback via management interface).

### 3. Release Abort Triggers
Automatically abort the release pipeline if:
- Any critical security vulnerability is detected in dependencies.
- Environment variables or secrets (such as JWT secrets or database connection strings) are missing or invalid.
- Health checks return non-200 status codes during post-build smoke testing.

## Bundled Resources

- **`scripts/release-pipeline.sh`**: Fully automated Bash script executing build, test, and tarball packaging.
- **`references/audit-checklist.md`**: Comprehensive checklist for security, performance, type safety, and test coverage.
- **`templates/delivery_manifest_template.md`**: Standardized enterprise release manifest template.
