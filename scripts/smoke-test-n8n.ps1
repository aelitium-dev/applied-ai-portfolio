param(
  [string]$BaseUrl = "http://localhost:5678",
  [string]$Workflow = "01"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"

function Set-Prop($object, [string]$name, $value) {
  $object | Add-Member -NotePropertyName $name -NotePropertyValue $value -Force
}

switch ($Workflow) {
  "01" {
    $path = "lead-intake-router"
    $payloadPath = Join-Path $root "01-lead-intake-router/test-payloads/01-enterprise.json"
    $payloadObject = Get-Content $payloadPath -Raw | ConvertFrom-Json

    Set-Prop $payloadObject "lead_id" "smoke-lead-$stamp"
    Set-Prop $payloadObject "email" "smoke-$stamp@industratech.fr"
    Set-Prop $payloadObject "received_at" (Get-Date).ToUniversalTime().ToString("o")

    $requiredFields = @("idempotency_hit", "request_status", "route_to", "needs_human_review", "summary")
    $prefix = "lead-$stamp"
  }

  "02" {
    $path = "email-triage-agent"
    $payloadPath = Join-Path $root "02-email-triage-agent/test-payloads/01-billing.json"
    $payloadObject = Get-Content $payloadPath -Raw | ConvertFrom-Json

    Set-Prop $payloadObject "email_id" "smoke-email-$stamp"
    Set-Prop $payloadObject "subject" "Invoice charged twice smoke $stamp"
    Set-Prop $payloadObject "body_text" "Invoice $stamp was charged twice. Please fix today."
    Set-Prop $payloadObject "received_at" (Get-Date).ToUniversalTime().ToString("o")

    $requiredFields = @("idempotency_hit", "request_status", "route_to", "needs_human_review", "summary")
    $prefix = "email-$stamp"
  }

  default {
    throw "Unknown workflow '$Workflow'. Use '01' or '02'."
  }
}

function Assert-FieldPresent($object, [string]$field, [string]$label) {
  if (-not ($object.PSObject.Properties.Name -contains $field)) {
    throw "$label missing field '$field'"
  }

  $value = $object.$field

  if ($null -eq $value) {
    throw "$label field '$field' is null"
  }

  if ($value -is [string] -and [string]::IsNullOrWhiteSpace($value)) {
    throw "$label field '$field' is empty"
  }
}

$uri = "$BaseUrl/webhook/$path"
$payload = $payloadObject | ConvertTo-Json -Depth 20

Write-Host "Smoke testing workflow $Workflow at $uri"
Write-Host "Payload source: $payloadPath"
Write-Host "Smoke stamp: $stamp"

$r1 = Invoke-RestMethod -Uri $uri -Method Post -Body $payload -ContentType "application/json"
$r2 = Invoke-RestMethod -Uri $uri -Method Post -Body $payload -ContentType "application/json"

$outDir = Join-Path $root "smoke-output"
New-Item -ItemType Directory -Force $outDir | Out-Null

$r1Path = Join-Path $outDir "$prefix-r1.json"
$r2Path = Join-Path $outDir "$prefix-r2.json"

$r1 | ConvertTo-Json -Depth 30 | Set-Content $r1Path
$r2 | ConvertTo-Json -Depth 30 | Set-Content $r2Path

foreach ($field in $requiredFields) {
  Assert-FieldPresent $r1 $field "r1"
  Assert-FieldPresent $r2 $field "r2"
}

if ($r1.idempotency_hit -ne $false) {
  throw "Expected r1.idempotency_hit=false, got '$($r1.idempotency_hit)'"
}

if ($r2.idempotency_hit -ne $true) {
  throw "Expected r2.idempotency_hit=true, got '$($r2.idempotency_hit)'"
}

if ($r1.request_status -ne "processed") {
  throw "Expected r1.request_status=processed, got '$($r1.request_status)'"
}

if ($r2.request_status -ne "duplicate_replayed") {
  throw "Expected r2.request_status=duplicate_replayed, got '$($r2.request_status)'"
}

if ($r1.anthropic_id -ne $r2.anthropic_id) {
  throw "Expected r1/r2 anthropic_id to match on duplicate replay. r1='$($r1.anthropic_id)' r2='$($r2.anthropic_id)'"
}

Write-Host "PASS workflow $Workflow"
Write-Host "r1 -> idempotency_hit=$($r1.idempotency_hit), request_status=$($r1.request_status), route_to=$($r1.route_to), needs_human_review=$($r1.needs_human_review)"
Write-Host "r2 -> idempotency_hit=$($r2.idempotency_hit), request_status=$($r2.request_status), route_to=$($r2.route_to), needs_human_review=$($r2.needs_human_review)"
Write-Host "anthropic_id=$($r1.anthropic_id)"
Write-Host "Saved: $r1Path"
Write-Host "Saved: $r2Path"
