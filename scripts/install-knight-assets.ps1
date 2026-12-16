param(
  [Parameter(Mandatory = $true)]
  [string]$ZipPath
)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression.FileSystem
$repoRoot = Split-Path -Parent $PSScriptRoot
$expectedBranch = "dev/2.3-isometric"
$required = @(
  "idle.png","walk.png","run.png","light_attack.png","light_attack_2.png",
  "light_attack_3.png","heavy_attack.png","hurt.png","death.png","guard.png",
  "guard_start.png","crouch_run.png","dodge_roll.png","run_backwards.png",
  "strafe_left.png","strafe_right.png","turn_180.png","unsheath.png","atlas.json"
)
if (-not (Test-Path -LiteralPath $ZipPath -PathType Leaf)) { throw "ZIP not found: $ZipPath" }
$branch = (& git -C $repoRoot branch --show-current).Trim()
if ($branch -ne $expectedBranch) { throw "当前分支为 '$branch'，请先切换到 '$expectedBranch'。" }
$zip = [System.IO.Compression.ZipFile]::OpenRead((Resolve-Path $ZipPath))
try {
  $entries = @($zip.Entries | ForEach-Object { $_.FullName.Replace('client/assets/knight/','') })
  foreach ($name in $required) {
    if ($entries -notcontains $name) { throw "素材包缺少文件：$name" }
  }
} finally { $zip.Dispose() }
$dest = Join-Path $repoRoot "client/assets/knight"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Expand-Archive -LiteralPath (Resolve-Path $ZipPath) -DestinationPath $repoRoot -Force
& git -C $repoRoot add "client/assets/knight"
& git -C $repoRoot diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
  Write-Host "素材已存在且没有待提交变更；无需重复上传。" -ForegroundColor Yellow
  exit 0
}
& git -C $repoRoot commit -m "assets: add HD knight directional animation atlas"
if ($LASTEXITCODE -ne 0) { throw "Git commit failed." }
& git -C $repoRoot push origin $expectedBranch
if ($LASTEXITCODE -ne 0) { throw "Git push failed." }
Write-Host "Knight atlas uploaded to GitHub branch $expectedBranch" -ForegroundColor Green
