param(
  [switch]$RequireClean
)

$ErrorActionPreference = "Stop"

$failures = New-Object System.Collections.Generic.List[string]

function Add-Failure {
  param([string]$Message)
  $failures.Add($Message) | Out-Null
  Write-Host "[FAIL] $Message" -ForegroundColor Red
}

function Add-Pass {
  param([string]$Message)
  Write-Host "[ OK ] $Message" -ForegroundColor Green
}

function Add-Info {
  param([string]$Message)
  Write-Host "[INFO] $Message" -ForegroundColor Cyan
}

function Invoke-GitGrep {
  param([string[]]$Arguments)
  $output = & git grep @Arguments 2>$null
  if ($LASTEXITCODE -eq 1) {
    return @()
  }
  if ($LASTEXITCODE -ne 0) {
    throw "git grep failed: git grep $($Arguments -join ' ')"
  }
  return @($output)
}

$repoRoot = (& git rev-parse --show-toplevel).Trim()
Set-Location $repoRoot
$publicationCheckPath = "scripts/publication-check.ps1"

Add-Info "Repository: $repoRoot"

$status = @(& git status --short)
if ($status.Count -gt 0) {
  Add-Info "Working tree has changes:"
  $status | ForEach-Object { Write-Host "  $_" }
  if ($RequireClean) {
    Add-Failure "Working tree is not clean."
  }
} else {
  Add-Pass "Working tree is clean."
}

$trackedFiles = @(& git ls-files)
$untrackedFiles = @(& git ls-files --others --exclude-standard)
$publicFiles = @($trackedFiles + $untrackedFiles | Sort-Object -Unique)

$jsonFiles = @($publicFiles | Where-Object { $_ -match '\.json$' })
$invalidJson = New-Object System.Collections.Generic.List[string]
foreach ($file in $jsonFiles) {
  try {
    Get-Content -Raw -LiteralPath $file | ConvertFrom-Json | Out-Null
  } catch {
    $invalidJson.Add("$file - $($_.Exception.Message)") | Out-Null
  }
}

if ($invalidJson.Count -eq 0) {
  Add-Pass "Public JSON files are valid ($($jsonFiles.Count))."
} else {
  $invalidJson | ForEach-Object { Add-Failure "Invalid JSON: $_" }
}

$ptFiles = @($publicFiles | Where-Object { $_ -match '\.pt\.md$' })
if ($ptFiles.Count -eq 0) {
  Add-Pass "No public .pt.md files."
} else {
  $ptFiles | ForEach-Object { Add-Failure "Public Portuguese markdown file: $_" }
}

$blockedPathPattern = '(?i)(^|/)(training|formation|superpowers|aelitium_os|aelitium-os|command-center)(/|$)'
$blockedPaths = @($publicFiles | Where-Object { $_ -match $blockedPathPattern -or $_ -match '(?i)AELITIUM_OS' })
if ($blockedPaths.Count -eq 0) {
  Add-Pass "No public internal training or AELITIUM_OS paths."
} else {
  $blockedPaths | ForEach-Object { Add-Failure "Blocked public path: $_" }
}

$simpleHashMatches = Invoke-GitGrep @("--untracked", "-n", "-I", "-e", "simpleHash", "--", ".", ":(exclude)$publicationCheckPath")
if ($simpleHashMatches.Count -eq 0) {
  Add-Pass "No simpleHash references remain."
} else {
  $simpleHashMatches | ForEach-Object { Add-Failure "simpleHash reference: $_" }
}

$removedDocMatches = Invoke-GitGrep @("--untracked", "-n", "-I", "-E", "-e", "docs/training-index\.pt\.md|training-guide\.pt\.md", "--", ".", ":(exclude)$publicationCheckPath")
if ($removedDocMatches.Count -eq 0) {
  Add-Pass "No README or doc links to removed training files."
} else {
  $removedDocMatches | ForEach-Object { Add-Failure "Removed-doc reference: $_" }
}

$textFiles = @($publicFiles | Where-Object { $_ -match '\.(md|json|txt|ps1|js|yml|yaml)$' })
$secretPatterns = @(
  'sk-ant-[A-Za-z0-9_-]{20,}',
  'sk-(proj-)?[A-Za-z0-9_-]{32,}',
  'ghp_[A-Za-z0-9]{20,}',
  'AKIA[0-9A-Z]{16}',
  '-----BEGIN (RSA |OPENSSH |EC |DSA )?PRIVATE KEY-----',
  '(?i)(api[_-]?key|secret|token|password)\s*[:=]\s*["''](?!\$env\.|process\.env\.|env\.|<|your_|example|replace_|dummy)[A-Za-z0-9_./+=-]{16,}["'']'
)

$secretMatches = New-Object System.Collections.Generic.List[string]
foreach ($pattern in $secretPatterns) {
  foreach ($file in $textFiles) {
    $matches = Select-String -LiteralPath $file -Pattern $pattern -AllMatches -ErrorAction SilentlyContinue
    foreach ($match in $matches) {
      $secretMatches.Add("$($match.Path):$($match.LineNumber):$($match.Line.Trim())") | Out-Null
    }
  }
}

if ($secretMatches.Count -eq 0) {
  Add-Pass "No obvious secret literals found."
} else {
  $secretMatches | Sort-Object -Unique | ForEach-Object { Add-Failure "Potential secret literal: $_" }
}

if ($failures.Count -gt 0) {
  Write-Host ""
  Write-Host "Publication check failed with $($failures.Count) issue(s)." -ForegroundColor Red
  exit 1
}

Write-Host ""
Write-Host "Publication check passed." -ForegroundColor Green
