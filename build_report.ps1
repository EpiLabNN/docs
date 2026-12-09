param(
    [string]$Output = "FINAL_REPORT.pdf"
)

$docsRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourcePath = Join-Path $docsRoot "FINAL_REPORT.html"
$outputPath = if ([System.IO.Path]::IsPathRooted($Output)) {
    $Output
} else {
    Join-Path $docsRoot $Output
}

if (-not (Test-Path -LiteralPath $sourcePath)) {
    throw "Report source not found: $sourcePath"
}

$browserCandidates = @(
    "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Microsoft\Edge\Application\msedge.exe",
    "C:\Program Files\Google\Chrome\Application\chrome.exe",
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
)
$browser = $browserCandidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $browser) {
    throw "Microsoft Edge or Google Chrome is required to build the PDF."
}

$sourceUri = [System.Uri]::new((Resolve-Path -LiteralPath $sourcePath).Path).AbsoluteUri
$resolvedOutput = [System.IO.Path]::GetFullPath($outputPath)

& $browser `
    --headless=new `
    --disable-gpu `
    --allow-file-access-from-files `
    --run-all-compositor-stages-before-draw `
    --no-pdf-header-footer `
    --print-to-pdf-no-header `
    "--print-to-pdf=$resolvedOutput" `
    $sourceUri

for ($attempt = 0; $attempt -lt 20 -and -not (Test-Path -LiteralPath $resolvedOutput); $attempt++) {
    Start-Sleep -Milliseconds 250
}

if (-not (Test-Path -LiteralPath $resolvedOutput)) {
    throw "The browser did not create $resolvedOutput"
}

Write-Output "Built $resolvedOutput"
