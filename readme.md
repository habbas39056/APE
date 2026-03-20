# Arabian Pearl Engineering Website - Setup Instructions

## Overview
This is a complete, responsive, and performance-optimized corporate website for Arabian Pearl Engineering (PVT) LTD. It is built with plain HTML5, CSS3, and vanilla JavaScript.

## Directory Structure
```
/
├── index.html          # Home Page
├── about.html          # About Page
├── services.html       # Services Page
├── projects.html       # Projects Page
├── contact.html        # Contact Page
├── css/
│   └── styles.css      # Main Stylesheet
├── js/
│   └── app.js          # Main JavaScript Logic
└── assets/
    ├── images/         # Place your images here
    └── documents/      # Place your PDF here
```

## Action Items for You

### 1. Add the Company Profile PDF
Copy your PDF file named `Company Profile compressed.pdf` into the `assets/documents/` folder.
- **Source:** `/mnt/data/Company Profile compressed.pdf` (from your system)
- **Destination:** `assets/documents/Company Profile compressed.pdf`

### 2. Replace Placeholder Images
The website currently uses placeholder images. You need to replace them with your real photos.
1.  **Extract Images:** Open your PDF and extract the images (certificates, project photos, team photos).
2.  **Save Images:** Save them to the `assets/images/` folder.
3.  **Update HTML:** Open the HTML files (`index.html`, `about.html`, etc.) and update the `src` attributes of the `<img>` tags to point to your new image files.

**Example:**
Change this:
```html
<img src="https://placehold.co/600x400?text=Project+1" alt="Project 1">
```
To this:
```html
<img src="assets/images/my-real-project-photo.jpg" alt="Project 1">
```

### 3. Customize Contact Forms
The contact forms in `contact.html` currently do not send emails. You will need to connect them to a backend service or use a service like Formspree or Netlify Forms.

## Features
- **3D Hero Section:** CSS-based 3D parallax effect on the home page.
- **Responsive Design:** Works on Mobile, Tablet, and Desktop.
- **Performance:** Images are lazy-loaded for faster speed.
- **SEO:** Includes Schema.org JSON-LD for better search engine visibility.
- **Animations:** Smooth fade-up animations and interactive elements.

## Browser Support
The website supports all modern browsers (Chrome, Firefox, Safari, Edge).
