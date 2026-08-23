$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$venv = Join-Path $root ".venv"
if (-not (Test-Path (Join-Path $venv "Scripts\python.exe"))) {
    throw "Virtual environment not found. Run 'uv sync' from $root first."
}

& (Join-Path $venv "Scripts\Activate.ps1")

Set-Location $root
pnpm tauri dev
