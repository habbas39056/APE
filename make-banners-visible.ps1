# PowerShell script to make hero banner images visible by reducing gradient opacity

$files = @(
    @{file = "about.html"; search = "background: linear-gradient\(rgba\(139, 47, 92, 0\.85\), rgba\(107, 30, 63, 0\.85\)\), url\('images/hero-banner\.png'\)"; replace = "background: linear-gradient(rgba(139, 47, 92, 0.4), rgba(107, 30, 63, 0.4)), url('images/hero-banner.png')" },
    @{file = "services.html"; search = "background: linear-gradient\(rgba\(139, 47, 92, 0\.85\), rgba\(107, 30, 63, 0\.85\)\), url\('images/fabrication\.png'\)"; replace = "background: linear-gradient(rgba(139, 47, 92, 0.4), rgba(107, 30, 63, 0.4)), url('images/fabrication.png')" },
    @{file = "projects.html"; search = "background: linear-gradient\(rgba\(139, 47, 92, 0\.85\), rgba\(107, 30, 63, 0\.85\)\), url\('images/piping\.png'\)"; replace = "background: linear-gradient(rgba(139, 47, 92, 0.4), rgba(107, 30, 63, 0.4)), url('images/piping.png')" },
    @{file = "contact.html"; search = "background: linear-gradient\(rgba\(139, 47, 92, 0\.85\), rgba\(107, 30, 63, 0\.85\)\), url\('images/boiler\.png'\)"; replace = "background: linear-gradient(rgba(139, 47, 92, 0.4), rgba(107, 30, 63, 0.4)), url('images/boiler.png')" }
)

foreach ($item in $files) {
    $content = Get-Content $item.file -Raw
    $content = $content -replace $item.search, $item.replace
    Set-Content -Path $item.file -Value $content
    Write-Host "Updated $($item.file) - reduced gradient opacity to 0.4"
}

Write-Host "`nHero banner images are now visible!"
