# PowerShell script to add hero banner background images

$files = @(
    @{file = "index.html"; search = "background: linear-gradient\(135deg, rgba\(15, 23, 42, 0\.95\) 0%, rgba\(30, 41, 59, 0\.8\) 50%, rgba\(15, 23, 42, 0\.95\) 100%\), url\('\.\./assets/images/hero-bg-placeholder\.jpg'\)"; replace = "background: linear-gradient(135deg, rgba(15, 23, 42, 0.85) 0%, rgba(30, 41, 59, 0.75) 50%, rgba(15, 23, 42, 0.85) 100%), url('images/hero-banner.png')" },
    @{file = "about.html"; search = "\.page-header-simple \{\s+background-color: var\(--primary-color\);"; replace = ".page-header-simple {`r`n            background: linear-gradient(rgba(139, 47, 92, 0.85), rgba(107, 30, 63, 0.85)), url('images/hero-banner.png');`r`n            background-size: cover;`r`n            background-position: center;`r`n            background-attachment: fixed;" },
    @{file = "services.html"; search = "\.page-header-simple \{\s+background-color: var\(--primary-color\);"; replace = ".page-header-simple {`r`n            background: linear-gradient(rgba(139, 47, 92, 0.85), rgba(107, 30, 63, 0.85)), url('images/fabrication.png');`r`n            background-size: cover;`r`n            background-position: center;`r`n            background-attachment: fixed;" },
    @{file = "projects.html"; search = "\.page-header-simple \{\s+background-color: var\(--primary-color\);"; replace = ".page-header-simple {`r`n            background: linear-gradient(rgba(139, 47, 92, 0.85), rgba(107, 30, 63, 0.85)), url('images/piping.png');`r`n            background-size: cover;`r`n            background-position: center;`r`n            background-attachment: fixed;" },
    @{file = "contact.html"; search = "\.page-header-simple \{\s+background-color: var\(--primary-color\);"; replace = ".page-header-simple {`r`n            background: linear-gradient(rgba(139, 47, 92, 0.85), rgba(107, 30, 63, 0.85)), url('images/boiler.png');`r`n            background-size: cover;`r`n            background-position: center;`r`n            background-attachment: fixed;" }
)

foreach ($item in $files) {
    $content = Get-Content $item.file -Raw
    $content = $content -replace $item.search, $item.replace
    Set-Content -Path $item.file -Value $content
    Write-Host "Updated $($item.file)"
}

Write-Host "`nHero banner images added to all pages!"
