#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
cd "${REPO_ROOT}"

rm -rf lib/core/api/generated

npx --yes @openapitools/openapi-generator-cli generate \
  -i contracts/openapi.yaml \
  -g dart-dio \
  -o lib/core/api/generated \
  --additional-properties=serializationLibrary=json_serializable,pubName=oanyeh_api,pubLibrary=oanyeh_api,enumUnknownDefaultCase=true

# Keep language version aligned with root pubspec.yaml (^3.13.0) so CFE parts under lib/ match.
sed -i.bak "s/sdk: '>=3.5.0 <4.0.0'/sdk: '^3.13.0'/" lib/core/api/generated/pubspec.yaml
rm -f lib/core/api/generated/pubspec.yaml.bak

(
  cd lib/core/api/generated
  dart pub get
  dart run build_runner build --delete-conflicting-outputs
)
