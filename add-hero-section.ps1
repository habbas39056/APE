# Script to add hero section with banner image to services.html, contact.html, and projects.html

$files = @(
    @{
        path     = "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\services.html"
        title    = "Our Services"
        subtitle = "Comprehensive engineering solutions for your industrial needs."
    },
    @{
        path     = "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\contact.html"
        title    = "Contact Us"
        subtitle = "Get in touch with our team for inquiries, quotes, and career opportunities."
    },
    @{
        path     = "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\projects.html"
        title    = "Our Projects"
        subtitle = "Delivering excellence in every project, from concept to commissioning."
    }
)

foreach ($file in $files) {
    Write-Host "Processing $($file.path)..."
    
    # Read the file content
    $content = Get-Content $file.path -Raw -Encoding UTF8
    
    # Create the new hero section HTML
    $newHeroSection = @"
    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-bg"></div>
        <div class="hero-content">
            <h1 class="fade-up">$($file.title)</h1>
            <p class="fade-up" style="max-width: 600px; margin: 0 auto;">$($file.subtitle)</p>
        </div>
    </section>
"@
    
    # Replace the page-header div with the new hero section
    # The pattern matches the entire page-header div including its content
    $pattern = '(?s)<div class="page-header"[^>]*>.*?</div>\s*</div>'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $newHeroSection
        
        # Write the updated content back
        Set-Content $file.path -Value $content -Encoding UTF8 -NoNewline
        
        Write-Host "Updated $($file.path) - Added hero section with hero-bg div"
    }
    else {
        Write-Host "WARNING: Could not find page-header in $($file.path)"
    }
}

Write-Host "`nAll files updated successfully!"
Write-Host "Changes made:"
Write-Host "1. Replaced page-header div with proper hero section"
Write-Host "2. Added hero-bg div to display the banner image"
Write-Host "3. Added hero-content div with proper styling"
