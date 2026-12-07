#Requires -Version 5.1
#Requires -RunAsAdministrator
param([switch]$DryRun,[switch]$Force,[string[]]$Components=@())
$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'deploy.ps1') -Environment development -DryRun:$DryRun -Force:$Force -Components $Components
exit $LASTEXITCODE
