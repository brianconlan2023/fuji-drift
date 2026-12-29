<#
.SYNOPSIS
  Official Coolify v4 REST API deployer for Manifest Drift Skyline GTR on Hetzner (https://panel.wallverse.live).
#>
param(
  [string]$CoolifyUrl = "https://panel.wallverse.live",
  [string]$Domain = "https://manifest-drift.204.168.138.61.sslip.io"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$EnvCandidates = @(
  (Join-Path $Root ".env.local"),
  "C:\Users\babar\projects\webverse-new-york\.env.local",
  "C:\Users\babar\projects\manifest-gp\.env.local"
)

if (-not $env:COOLIFY_API_TOKEN) {
  foreach ($ef in $EnvCandidates) {
    if (Test-Path $ef) {
      Get-Content $ef | ForEach-Object {
        if ($_ -match "^\s*COOLIFY_API_TOKEN\s*=\s*(.+)\s*$") {
          $env:COOLIFY_API_TOKEN = $Matches[1].Trim('"', "'", " ")
        }
      }
      if ($env:COOLIFY_API_TOKEN) { break }
    }
  }
}

if (-not $env:COOLIFY_API_TOKEN) {
  throw "COOLIFY_API_TOKEN not found in env or local .env.local files."
}

$Headers = @{
  "Authorization" = "Bearer $($env:COOLIFY_API_TOKEN)"
  "Accept"        = "application/json"
  "Content-Type"  = "application/json"
}

$Api = "$($CoolifyUrl.TrimEnd('/'))/api/v1"
$HetznerServerUuid = "um4fjsk7gcns5lfnspu73pcc"
$DestinationUuid   = "vp78axmfvzoquukxthw4eso6"
$GithubAppUuid     = "yiagppk29ejknr3xng7jhjn1"

$Projects = Invoke-RestMethod -Method Get -Uri "$Api/projects" -Headers $Headers
$Project = $Projects | Where-Object { $_.name -eq "Manifest Drift Skyline GTR" } | Select-Object -First 1
if (-not $Project) {
  $Project = Invoke-RestMethod -Method Post -Uri "$Api/projects" -Headers $Headers -Body (@{
    name        = "Manifest Drift Skyline GTR"
    description = "120 Hz 3D WebGL Nissan Skyline GT-R R34 drift rally experience on Mount Fuji North Shore"
  } | ConvertTo-Json)
}

$ExistingApps = Invoke-RestMethod -Method Get -Uri "$Api/applications" -Headers $Headers
$App = $ExistingApps | Where-Object { $_.git_repository -match "fuji-drift" -or $_.name -eq "Manifest Drift Skyline GTR" } | Select-Object -First 1

if (-not $App) {
  $App = Invoke-RestMethod -Method Post -Uri "$Api/applications/public" -Headers $Headers -Body (@{
    project_uuid     = $Project.uuid
    server_uuid      = $HetznerServerUuid
    environment_name = "production"
    destination_uuid = $DestinationUuid
    git_repository   = "https://github.com/brianconlan2023/fuji-drift"
    git_branch       = "main"
    build_pack       = "dockerfile"
    ports_exposes    = "80"
    name             = "Manifest Drift Skyline GTR"
    description      = "Manifest Drift Skyline GTR — 120 Hz 3D WebGL Rally Drift Simulator"
    domains          = $Domain
    instant_deploy   = $false
  } | ConvertTo-Json)
}

Invoke-RestMethod -Method Patch -Uri "$Api/applications/$($App.uuid)" -Headers $Headers -Body (@{
  name                     = "Manifest Drift Skyline GTR"
  domains                  = $Domain
  ports_exposes            = "80"
  health_check_enabled     = $true
  health_check_path        = "/health"
  health_check_port        = "80"
  health_check_method      = "GET"
  health_check_return_code = 200
} | ConvertTo-Json) | Out-Null

$Deploy = Invoke-RestMethod -Method Post -Uri "$Api/deploy" -Headers $Headers -Body (@{ uuid = $App.uuid; force = $true } | ConvertTo-Json)
Write-Host "App UUID: $($App.uuid)"
Write-Host "Deployment Queued: $($Deploy | ConvertTo-Json -Compress)"
Write-Host "Live HTTPS URL: $Domain"
