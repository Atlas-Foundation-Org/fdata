
Write-Host "🚀 Setting up fdata dependencies for Windows..." -ForegroundColor Cyan


if (-not (Test-Path "C:\msys64\ucrt64\bin")) {
    Write-Host "MSYS2 not found. Please install it first: https://www.msys2.org/" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path "bin")) {
    New-Item -ItemType Directory -Path "bin" | Out-Null
}
$dlls = @(
    "libcrypto-4-x64.dll",
    "libssl-4-x64.dll",
    "libnetcdf.dll",
    "libnetcdff.dll",
    "libhdf5.dll",
    "libhdf5_hl.dll",
    "zlib1.dll",
    "libcurl.dll"
)

Write-Host "Copying required DLLs to bin/..." -ForegroundColor Yellow
foreach ($dll in $dlls) {
    $source = "C:\msys64\ucrt64\bin\$dll"
    if (Test-Path $source) {
        Copy-Item -Path $source -Destination "bin\" -Force
        Write-Host "  ✅ $dll" -ForegroundColor Green
    } else {
        Write-Host "$dll not found (skipping)" -ForegroundColor DarkYellow
    }
}

Write-Host "Setup complete! You can now run: .\bin\test.exe" -ForegroundColor Cyan