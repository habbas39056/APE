# PowerShell script to add responsive CSS link to all HTML files
$htmlFiles = Get-ChildItem -Path "." -Filter "*.html" -File
$cssLink = '    <link rel="stylesheet" href="css/responsive.css">'

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw
    
    # Check if the responsive.css link already exists
    if ($content -notmatch 'responsive\.css') {
        Write-Host "Processing: $($file.Name)"
        
        # Find the </title> tag and add the CSS link after it
        if ($content -match '(<title>.*?</title>)(\r?\n)') {
            $newContent = $content -replace '(<title>.*?</title>)(\r?\n)', "`$1`$2$cssLink`$2"
            Set-Content -Path $file.FullName -Value $newContent -NoNewline
            Write-Host "  ✓ Added responsive CSS link to $($file.Name)" -ForegroundColor Green
        } else {
            Write-Host "  ✗ Could not find </title> tag in $($file.Name)" -ForegroundColor Yellow
        }
    } else {
        Write-Host "Skipping: $($file.Name) - already has responsive CSS link" -ForegroundColor Cyan
    }
}

Write-Host "`nDone! All HTML files have been updated." -ForegroundColor Green
