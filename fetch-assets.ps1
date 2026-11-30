# Downloads every image the README uses from your site into .\assets
# Run from the repo folder:  powershell -ExecutionPolicy Bypass -File .\fetch-assets.ps1
$base = "https://arifiinson.is-cool.dev/assets"
$files = @(
  "photo.png",
  "logos/an-nur-logo.png", "logos/telosforge.png", "logos/nexblox-logo.png", "logos/pubgm.jpg",
  "icons/html.svg", "icons/css.svg", "icons/javascript.svg", "icons/typescript.svg",
  "icons/react.svg", "icons/nodejs.svg", "icons/nextjs.svg", "icons/vercel.svg",
  "icons/supabase.svg", "icons/convex.svg", "icons/aws.svg", "icons/polar.svg",
  "icons/roblox-studio.svg"
)
foreach ($f in $files) {
  $dest = Join-Path "assets" $f
  New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
  try {
    Invoke-WebRequest -Uri "$base/$f" -OutFile $dest -UseBasicParsing
    Write-Host "ok   $f"
  } catch {
    Write-Host "FAIL $f  ($($_.Exception.Message))"
  }
}
