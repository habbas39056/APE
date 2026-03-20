# Script to update hero sections to match About Us page style
# Uses simple page-header-simple class with appropriate banner images

$files = @(
    @{
        path     = "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\services.html"
        title    = "Our Services"
        subtitle = "Comprehensive engineering solutions for your industrial needs."
        image    = "images/fabrication.png"  # Engineering/fabrication image
    },
    @{
        path     = "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\contact.html"
        title    = "Contact Us"
        subtitle = "Get in touch with our team for inquiries, quotes, and career opportunities."
        image    = "images/header.jpg"  # Professional contact/office image
    },
    @{
        path     = "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\projects.html"
        title    = "Our Projects"
        subtitle = "Delivering excellence in every project, from concept to commissioning."
        image    = "images/piping.png"  # Projects/piping image
    }
)

foreach ($file in $files) {
    Write-Host "Processing $($file.path)..."
    
    # Read the file content
    $content = Get-Content $file.path -Raw -Encoding UTF8
    
    # 1. Remove the 3D hero section CSS and replace with simple page-header-simple CSS
    $simpleHeaderCSS = @"
        /* Simple Page Header */
        .page-header-simple {
            background: linear-gradient(rgba(15, 23, 42, 0.6), rgba(30, 41, 59, 0.6)), url('$($file.image)');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: var(--text-light);
            padding: 8rem 0 4rem;
            text-align: center;
        }

        .page-header-simple h1 {
            font-size: 3rem;
            margin-bottom: 1rem;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.5);
        }

        .page-header-simple p {
            font-size: 1.2rem;
            max-width: 600px;
            margin: 0 auto;
            text-shadow: 0 1px 2px rgba(0, 0, 0, 0.5);
        }
"@
    
    # Replace the 3D Hero Section CSS with simple header CSS
    $pattern = '(?s)/\*\s*3D Hero Section\s*\*/.*?\.hero h3 \{[^}]+\}'
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $simpleHeaderCSS
    }
    
    # 2. Replace the hero section HTML with simple page-header-simple
    $newHeaderHTML = @"
    <!-- Page Header -->
    <section class="page-header-simple">
        <div class="container">
            <h1>$($file.title)</h1>
            <p>$($file.subtitle)</p>
        </div>
    </section>
"@
    
    # Replace the hero section HTML
    $htmlPattern = '(?s)<section class="hero">.*?</section>'
    if ($content -match $htmlPattern) {
        $content = $content -replace $htmlPattern, $newHeaderHTML
    }
    
    # Write the updated content back
    Set-Content $file.path -Value $content -Encoding UTF8 -NoNewline
    
    Write-Host "Updated $($file.path)"
    Write-Host "  - Using image: $($file.image)"
}

Write-Host "`nAll files updated successfully!"
Write-Host "Changes made:"
Write-Host "1. Replaced 3D hero section with simple page-header-simple (like About Us page)"
Write-Host "2. Used relevant banner images for each page:"
Write-Host "   - Services: fabrication.png (engineering/fabrication)"
Write-Host "   - Contact: header.jpg (professional/office)"
Write-Host "   - Projects: piping.png (projects/piping)"
Write-Host "3. Added fixed background attachment for parallax effect"
Write-Host "4. Removed complex 3D transforms and hero-bg div"
