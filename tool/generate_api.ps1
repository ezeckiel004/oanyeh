$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $repoRoot
try {
  if (Test-Path 'lib/core/api/generated') {
    Remove-Item -Recurse -Force 'lib/core/api/generated'
  }

  npx --yes @openapitools/openapi-generator-cli generate `
    -i contracts/openapi.yaml `
    -g dart-dio `
    -o lib/core/api/generated `
    --additional-properties=serializationLibrary=json_serializable,pubName=oanyeh_api,pubLibrary=oanyeh_api,enumUnknownDefaultCase=true

  # Keep language version aligned with root pubspec.yaml (^3.13.0) so CFE parts under lib/ match.
  $genPubspec = 'lib/core/api/generated/pubspec.yaml'
  $content = Get-Content -Raw $genPubspec
  $content = $content -replace "sdk:\s*'>=3\.5\.0 <4\.0\.0'", "sdk: '^3.13.0'"
  Set-Content -NoNewline -Path $genPubspec -Value $content

  Push-Location 'lib/core/api/generated'
  try {
    dart pub get
    dart run build_runner build --delete-conflicting-outputs
  }
  finally {
    Pop-Location
  }
}
finally {
  Pop-Location
}
