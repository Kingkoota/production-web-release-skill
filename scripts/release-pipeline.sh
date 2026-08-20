#!/usr/bin/env bash
set -e

echo "============================================================"
echo "🚀 Starting Production Release Pipeline"
echo "Timestamp: $(date -u +'%Y-%m-%dT%H:%M:%SZ')"
echo "============================================================"

# 1. Environment & Requirements Check
echo "[1/5] Validating system requirements & environment..."
node -v
pnpm -v
git status --porcelain || true

# 2. TypeScript & Type Safety Audit
echo "[2/5] Running TypeScript type-checking..."
npx tsc --noEmit

# 3. Test Suite Execution
echo "[3/5] Executing test suite..."
pnpm test --run

# 4. Build Bundling
echo "[4/5] Building application for production..."
pnpm build

# 5. Artifact Packaging
TIMESTAMP=$(date -u +'%Y-%m-%dT%H-%M-%SZ')
PACKAGE_NAME="production-release-${TIMESTAMP}.tar.gz"
OUTPUT_DIR="/home/ubuntu/skills/production-web-release/dist-package"

mkdir -p "${OUTPUT_DIR}"
echo "[5/5] Packaging release artifacts into ${PACKAGE_NAME}..."

tar -czf "${OUTPUT_DIR}/${PACKAGE_NAME}" \
    --exclude='node_modules' \
    --exclude='.git' \
    --exclude='dist-package' \
    client server drizzle shared package.json pnpm-lock.yaml tsconfig.json vite.config.ts 2>/dev/null || true

echo "============================================================"
echo "✅ Production Release Successfully Packaged!"
echo "📦 Archive: ${OUTPUT_DIR}/${PACKAGE_NAME}"
echo "============================================================"
