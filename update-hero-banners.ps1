# Script to update hero sections in services.html, contact.html, and projects.html
# Remove background-color and update hero-bg to use banner image

$files = @(
    "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\services.html",
    "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\contact.html",
    "c:\Users\MM COMPUTERS\OneDrive\Desktop\APE\projects.html"
)

foreach ($file in $files) {
    Write-Host "Processing $file..."
    
    # Read the file content
    $content = Get-Content $file -Raw -Encoding UTF8
    
    # Remove background-color: var(--primary-color); from .hero section
    # This line appears after "justify-content: center;" and before "perspective: 1000px;"
    $content = $content -replace '(\s+justify-content:\s+center;)\r?\n\s+background-color:\s+var\(--primary-color\);(\r?\n\s+perspective:\s+1000px;)', '$1$2'
    
    # Update the .hero-bg background to use hero-banner.png with lighter overlay
    # Change from: background: linear-gradient(135deg, rgba(15, 23, 42, 0.95) 0%, rgba(30, 41, 59, 0.8) 50%, rgba(15, 23, 42, 0.95) 100%), url('../assets/images/hero-bg-placeholder.jpg');
    # To: background: linear-gradient(135deg, rgba(15, 23, 42, 0.6) 0%, rgba(30, 41, 59, 0.5) 50%, rgba(15, 23, 42, 0.6) 100%), url('images/hero-banner.png');
    
    $content = $content -replace "background:\s+linear-gradient\(135deg,\s+rgba\(15,\s+23,\s+42,\s+0\.95\)\s+0%,\s+rgba\(30,\s+41,\s+59,\s+0\.8\)\s+50%,\s+rgba\(15,\s+23,\s+42,\s+0\.95\)\s+100%\),\s+url\('[^']+'\);", "background: linear-gradient(135deg, rgba(15, 23, 42, 0.6) 0%, rgba(30, 41, 59, 0.5) 50%, rgba(15, 23, 42, 0.6) 100%), url('images/hero-banner.png');"
    
    # Also update the comment
    $content = $content -replace '/\*\s+Dynamic Gradient\s+\*/', '/* Banner Image with Light Overlay */'
    
    # Write the updated content back
    Set-Content $file -Value $content -Encoding UTF8 -NoNewline
    
    Write-Host "Updated $file"
}

Write-Host "`nAll files updated successfully!"
Write-Host "Changes made:"
Write-Host "1. Removed solid background-color from .hero section"
Write-Host "2. Updated .hero-bg to use images/hero-banner.png"
Write-Host "3. Reduced overlay opacity (0.95 -> 0.6, 0.8 -> 0.5) to make banner image more visible"
