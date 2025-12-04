# ================================
# File Scanner (User Input → TXT Output)
# ================================

# --- 1. Ask user for target folder ---
$TargetFolder = Read-Host "Enter folder path to scan"

if (-not (Test-Path $TargetFolder)) {
    Write-Host "Folder does not exist. Script stopping." -ForegroundColor Red
    exit
}

# --- 2. Scan all files in the folder (INCLUDING SUBFOLDERS) ---
$Files = Get-ChildItem -Path $TargetFolder -File -Recurse -ErrorAction SilentlyContinue

if (-not $Files) {
    Write-Host "No files found in the folder." -ForegroundColor Yellow
}

# --- 3. Prepare TXT output path (same folder as PS1 file) ---
$ScriptFolder = Split-Path -Parent $MyInvocation.MyCommand.Path
$OutputFile   = Join-Path $ScriptFolder "Scanned_File_Details.txt"

# Clear old file
Clear-Content -Path $OutputFile -ErrorAction SilentlyContinue

# --- 4. Collect file details ---
foreach ($f in $Files) {

    # Try get file owner
    try {
        $Owner = (Get-Acl $f.FullName).Owner
    } catch {
        $Owner = "Unknown"
    }

    $Info = @"
==========================
File Name      : $($f.Name)
Full Path      : $($f.FullName)
Last Modified  : $($f.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss"))
Size (KB)      : $([math]::Round($f.Length / 1KB, 2))
Modified By    : $Owner
==========================

"@

    Add-Content -Path $OutputFile -Value $Info
}

Write-Host "Done! File details saved to:" -ForegroundColor Green
Write-Host $OutputFile -ForegroundColor Cyan
