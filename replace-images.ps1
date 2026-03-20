# PowerShell script to replace placeholder images with real images

$files = @("index.html", "about.html", "services.html", "projects.html", "contact.html")

foreach ($file in $files) {
    $content = Get-Content $file -Raw
    
    # Replace stats background
    $content = $content -replace "url\('https://placehold\.co/1920x600\?text=Stats\+Background'\)", "url('images/stats.jpg')"
    
    # Replace fabrication images
    $content = $content -replace "https://placehold\.co/400x300\?text=Fabrication\+1", "images/fabrication.png"
    $content = $content -replace "https://placehold\.co/400x300\?text=Fabrication\+2", "https://images.unsplash.com/photo-1581094271901-8022df4466f9?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Fabrication\+3", "https://images.unsplash.com/photo-1581094794329-c8112a89af12?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Fabrication\+4", "https://images.unsplash.com/photo-1565008576549-57569a49371d?w=400"
    
    # Replace piping images
    $content = $content -replace "https://placehold\.co/400x300\?text=Piping\+1", "images/piping.png"
    $content = $content -replace "https://placehold\.co/400x300\?text=Piping\+2", "https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Piping\+3", "https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Piping\+4", "https://images.unsplash.com/photo-1587293852726-70cdb56c2866?w=400"
    
    # Replace boiler images
    $content = $content -replace "https://placehold\.co/400x300\?text=Boiler\+1", "images/boiler.png"
    $content = $content -replace "https://placehold\.co/400x300\?text=Boiler\+2", "https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Boiler\+3", "https://images.unsplash.com/photo-1513828583688-c52646db42da?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Boiler\+4", "https://images.unsplash.com/photo-1581092160562-40aa08e78837?w=400"
    
    # Replace turbine images
    $content = $content -replace "https://placehold\.co/400x300\?text=Turbine\+1", "images/turbine.png"
    $content = $content -replace "https://placehold\.co/400x300\?text=Turbine\+2", "https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Compressor\+1", "https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Compressor\+2", "https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400"
    
    # Replace coating images
    $content = $content -replace "https://placehold\.co/400x300\?text=Coating\+1", "images/coating.png"
    $content = $content -replace "https://placehold\.co/400x300\?text=Coating\+2", "https://images.unsplash.com/photo-1581092160562-40aa08e78837?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Coating\+3", "https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=400"
    $content = $content -replace "https://placehold\.co/400x300\?text=Coating\+4", "https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400"
    
    # Replace project images (600x400)
    $content = $content -replace "https://placehold\.co/600x400\?text=Piping\+Project\+1", "images/piping.png"
    $content = $content -replace "https://placehold\.co/600x400\?text=Piping\+Project\+2", "https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=600"
    $content = $content -replace "https://placehold\.co/600x400\?text=Boiler\+Project\+1", "images/boiler.png"
    $content = $content -replace "https://placehold\.co/600x400\?text=Boiler\+Project\+2", "https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=600"
    $content = $content -replace "https://placehold\.co/600x400\?text=Turbine\+Project\+1", "images/turbine.png"
    $content = $content -replace "https://placehold\.co/600x400\?text=Turbine\+Project\+2", "https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=600"
    $content = $content -replace "https://placehold\.co/600x400\?text=Fabrication\+Project\+1", "images/fabrication.png"
    $content = $content -replace "https://placehold\.co/600x400\?text=Fabrication\+Project\+2", "https://images.unsplash.com/photo-1581094271901-8022df4466f9?w=600"
    $content = $content -replace "https://placehold\.co/600x400\?text=Coating\+Project\+1", "images/coating.png"
    
    # Replace other common placeholders
    $content = $content -replace "https://placehold\.co/600x400\?text=Workshop\+View", "https://images.unsplash.com/photo-1581094794329-c8112a89af12?w=600"
    $content = $content -replace "https://placehold\.co/600x400\?text=Power\+Plant\+Piping", "images/piping.png"
    $content = $content -replace "https://placehold\.co/600x400\?text=Boiler\+Installation", "images/boiler.png"
    $content = $content -replace "https://placehold\.co/600x400\?text=Turbine\+Maintenance", "images/turbine.png"
    
    # Replace certificate placeholders
    $content = $content -replace "https://placehold\.co/300x400\?text=ISO\+45001:2018", "https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=300"
    $content = $content -replace "https://placehold\.co/300x400\?text=Registration", "https://images.unsplash.com/photo-1554224311-beee4f0d696c?w=300"
    $content = $content -replace "https://placehold\.co/300x400\?text=TUV\+Austria", "https://images.unsplash.com/photo-1450101499163-c8848c66ca85?w=300"
    $content = $content -replace "https://placehold\.co/300x400\?text=Chamber\+of\+Commerce", "https://images.unsplash.com/photo-1554224311-beee4f0d696c?w=300"
    
    # Replace client logos
    $content = $content -replace "https://placehold\.co/200x100\?text=[^""]+", "https://images.unsplash.com/photo-1560179707-f14e90ef3623?w=200"
    
    # Save the modified content
    Set-Content -Path $file -Value $content
}

Write-Host "Image replacement completed for all HTML files!"
