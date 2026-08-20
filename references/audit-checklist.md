# Production Readiness Audit Checklist

Use this checklist before authorizing any production release:

- [ ] **Type Safety:** `npx tsc --noEmit` returns 0 errors.
- [ ] **Test Coverage:** All unit and integration test suites pass successfully (`pnpm test --run`).
- [ ] **Database Synchronization:** Drizzle schema and migration SQL files are synchronized and verified via `webdev_execute_sql`.
- [ ] **Environment Security:** All secrets are securely requested via `webdev_request_secrets` and injected through environment variables; no hardcoded credentials exist in source code.
- [ ] **Asset Optimization:** Static assets are properly hosted or referenced via absolute storage URLs (`/manus-storage/...`) to prevent build or deployment timeouts.
- [ ] **Compliance & Audit Trails:** Logging and transaction routing (such as PayID or secure payment gateways) have verifiable audit logs.
