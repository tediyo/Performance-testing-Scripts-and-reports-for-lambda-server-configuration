Write-Host "Running Postman Collection with Newman..." -ForegroundColor Green
Write-Host ""

# Check if Newman is installed
try {
    $newmanVersion = newman --version 2>$null
    Write-Host "Newman is installed. Version: $newmanVersion" -ForegroundColor Yellow
} catch {
    Write-Host "Newman is not installed. Installing Newman..." -ForegroundColor Yellow
    npm install -g newman
}

Write-Host ""
Write-Host "Running the merged collection..." -ForegroundColor Green

# Run the collection with Newman
newman run merged_collection_for_newman.json --reporters cli,html --reporter-html-export report_newman.html

Write-Host ""
Write-Host "Test run completed! Check report_newman.html for detailed results." -ForegroundColor Green
Write-Host "Press any key to continue..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown") 