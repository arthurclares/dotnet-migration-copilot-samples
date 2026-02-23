# Quick Test Script for .NET 9.0 Upgrade
# This script helps you quickly test the upgraded ContosoUniversity application

param(
    [switch]$SkipBuild,
    [switch]$SetupDatabase,
    [switch]$RunOnly
)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "ContosoUniversity .NET 9.0 Test Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check .NET SDK
Write-Host "Checking .NET SDK..." -ForegroundColor Yellow
$dotnetVersion = dotnet --version
Write-Host "✓ .NET SDK Version: $dotnetVersion" -ForegroundColor Green
Write-Host ""

# Navigate to project directory
$projectPath = Join-Path $PSScriptRoot "ContosoUniversity"
if (-not (Test-Path $projectPath)) {
    Write-Host "✗ Error: ContosoUniversity project folder not found!" -ForegroundColor Red
    exit 1
}

Set-Location $projectPath
Write-Host "✓ Working directory: $projectPath" -ForegroundColor Green
Write-Host ""

# Setup Database if requested
if ($SetupDatabase) {
    Write-Host "Setting up SQL LocalDB..." -ForegroundColor Yellow
    
    # Check if LocalDB instance exists
    $localDbInfo = SqlLocalDB info mssqllocaldb 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Creating LocalDB instance 'mssqllocaldb'..." -ForegroundColor Yellow
        SqlLocalDB create mssqllocaldb
        SqlLocalDB start mssqllocaldb
        Write-Host "✓ LocalDB instance created and started" -ForegroundColor Green
    } else {
        Write-Host "✓ LocalDB instance 'mssqllocaldb' already exists" -ForegroundColor Green
        
        # Make sure it's started
        SqlLocalDB start mssqllocaldb 2>$null
    }
    Write-Host ""
}

# Build the application
if (-not $SkipBuild -and -not $RunOnly) {
    Write-Host "Cleaning and building application..." -ForegroundColor Yellow
    
    dotnet clean --verbosity quiet
    Write-Host "✓ Clean completed" -ForegroundColor Green
    
    dotnet restore --verbosity quiet
    Write-Host "✓ Restore completed" -ForegroundColor Green
    
    $buildOutput = dotnet build --no-restore 2>&1
    $buildSuccess = $LASTEXITCODE -eq 0
    
    if ($buildSuccess) {
        # Count errors and warnings
        $errors = ($buildOutput | Select-String "error").Count
        $warnings = ($buildOutput | Select-String "warning").Count
        
        Write-Host "✓ Build succeeded - $errors error(s), $warnings warning(s)" -ForegroundColor Green
    } else {
        Write-Host "✗ Build failed!" -ForegroundColor Red
        Write-Host $buildOutput
        exit 1
    }
    Write-Host ""
}

# Run the application
Write-Host "Starting application..." -ForegroundColor Yellow
Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Application will start on:" -ForegroundColor Cyan
Write-Host "  • https://localhost:5001" -ForegroundColor White
Write-Host "  • http://localhost:5000" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop the application" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$env:ASPNETCORE_ENVIRONMENT = 'Development'

if ($SkipBuild -or $RunOnly) {
    dotnet run --no-build
} else {
    dotnet run
}
