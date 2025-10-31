Write-Host "========================================" -ForegroundColor Green
Write-Host "IBM TechXchange 2025 - Setup Verification" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# 1. Check Virtual Environment
Write-Host "1. Checking Python Virtual Environment..." -ForegroundColor Yellow
if (Test-Path "venv\Scripts\activate.ps1") {
    Write-Host "✅ Virtual Environment exists" -ForegroundColor Green
} else {
    Write-Host "❌ Virtual Environment not found" -ForegroundColor Red
}

# 2. Check Python
Write-Host "`n2. Checking Python..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✅ Python is accessible: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Python not found" -ForegroundColor Red
}

# 3. Check Packages
Write-Host "`n3. Checking required packages..." -ForegroundColor Yellow
$packages = @("pandas", "numpy", "langchain", "crewai", "gradio", "jupyter")

foreach ($package in $packages) {
    try {
        python -c "import $package; print('✅ $package installed')"
    } catch {
        Write-Host "❌ $package not installed" -ForegroundColor Red
    }
}

# 4. Check Folder Structure
Write-Host "`n4. Checking folder structure..." -ForegroundColor Yellow
if (Test-Path "data-science-ai") {
    Get-ChildItem "data-science-ai" | ForEach-Object { Write-Host "   📁 $($_.Name)" }
    Write-Host "✅ Folder structure looks good!" -ForegroundColor Green
} else {
    Write-Host "❌ data-science-ai folder not found" -ForegroundColor Red
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "Setup check completed!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
