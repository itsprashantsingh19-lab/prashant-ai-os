# Prashant AI OS — Setup Script
# Run this script to install dependencies and configure the system

Write-Host "=== Prashant AI OS Setup ===" -ForegroundColor Cyan

# Check Node.js
$nodeVersion = node --version
Write-Host "Node.js: $nodeVersion" -ForegroundColor Green

# Install OpenClaw
Write-Host "`nInstalling OpenClaw..." -ForegroundColor Yellow
npm install -g openclaw@latest

# Initialize workspace
Write-Host "`nSetting up workspace..." -ForegroundColor Yellow
openclaw setup

# Create prashant_ai directories
$targetDirs = @(
    "$env:USERPROFILE\.prashant_ai\memory",
    "$env:USERPROFILE\.prashant_ai\logs",
    "$env:USERPROFILE\.prashant_ai\outputs",
    "$env:USERPROFILE\.prashant_ai\tokens"
)

foreach ($dir in $targetDirs) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}
Write-Host "Created ~/.prashant_ai/ directory structure" -ForegroundColor Green

Write-Host "`n=== Setup Complete ===" -ForegroundColor Cyan
Write-Host "Next steps:"
Write-Host "1. Copy config/openclaw.template.json to ~/.openclaw/openclaw.json"
Write-Host "2. Fill in your API keys in openclaw.json"
Write-Host "3. Run: openclaw daemon install"
Write-Host "4. Run: openclaw daemon start"
Write-Host "5. Add Telegram channel: openclaw channels add --channel telegram --token YOUR_BOT_TOKEN"
