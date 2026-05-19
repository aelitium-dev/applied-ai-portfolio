param(
  [int]$Port = 5678
)

$ErrorActionPreference = "Stop"

$apiKey = $env:ANTHROPIC_API_KEY
if ([string]::IsNullOrWhiteSpace($apiKey)) {
  $apiKey = [Environment]::GetEnvironmentVariable("ANTHROPIC_API_KEY", "User")
}

if ([string]::IsNullOrWhiteSpace($apiKey)) {
  throw "ANTHROPIC_API_KEY is not available. Set it as a User environment variable or in this PowerShell process before starting n8n."
}

$env:ANTHROPIC_API_KEY = $apiKey
$env:NODE_FUNCTION_ALLOW_BUILTIN = "fs,crypto"
$env:N8N_BLOCK_ENV_ACCESS_IN_NODE = "false"
$env:N8N_PORT = [string]$Port

Write-Host "Starting n8n on http://localhost:$Port"
Write-Host "NODE_FUNCTION_ALLOW_BUILTIN=fs,crypto"
Write-Host "N8N_BLOCK_ENV_ACCESS_IN_NODE=false"
Write-Host "ANTHROPIC_API_KEY is present but will not be printed."

n8n start
