use anyhow::{bail, Context, Result};
use resume_core::{render_html, ResumeData};
use std::io::Read;
use std::path::{Path, PathBuf};
use std::process::Command;

/// Renders resume data to a PDF using the named HTML template.
///
/// Prefers headless Chrome (`--print-to-pdf`) — real font matching and full
/// CSS support. Falls back to `wkhtmltopdf` when Chrome is not installed
/// (wkhtmltopdf's Qt4 WebKit ignores modern CSS and, on Apple Silicon under
/// Rosetta, fails to resolve any font family).
pub fn render_pdf(data: &ResumeData, template: &str) -> Result<Vec<u8>> {
    let html = render_html(data, template).context("failed to render template")?;

    let dir = tempfile::tempdir().context("failed to create temp dir")?;
    let html_path = dir.path().join("resume.html");
    let pdf_path = dir.path().join("resume.pdf");
    std::fs::write(&html_path, html).context("failed to write temp HTML")?;

    if let Some(chrome) = find_chrome() {
        render_with_chrome(&chrome, &html_path, &pdf_path)?;
    } else {
        render_with_wkhtmltopdf(&html_path, &pdf_path)?;
    }

    let mut pdf = Vec::new();
    std::fs::File::open(&pdf_path)
        .context("failed to open generated PDF")?
        .read_to_end(&mut pdf)
        .context("failed to read generated PDF")?;
    Ok(pdf)
}

fn find_chrome() -> Option<PathBuf> {
    let candidates: Vec<PathBuf> = vec![
        "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome".into(),
        "/Applications/Chromium.app/Contents/MacOS/Chromium".into(),
        "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge".into(),
        "/usr/bin/google-chrome".into(),
        "/usr/bin/google-chrome-stable".into(),
        "/usr/bin/chromium".into(),
        "/usr/bin/chromium-browser".into(),
    ];
    if let Ok(path) = std::env::var("CHROME_PATH") {
        let p = PathBuf::from(path);
        if p.exists() {
            return Some(p);
        }
    }
    candidates.into_iter().find(|p| p.exists())
}

fn render_with_chrome(chrome: &Path, html_path: &Path, pdf_path: &Path) -> Result<()> {
    // Chrome takes page size/margins from @page CSS, not CLI flags. Generated
    // templates declare `@page { margin: 0; ... }` because wkhtmltopdf margins
    // came from CLI args — restore the same 15mm for Chrome.
    let html = std::fs::read_to_string(html_path)?;
    if html.contains("@page { margin: 0;") {
        std::fs::write(
            html_path,
            html.replace("@page { margin: 0;", "@page { margin: 15mm;"),
        )?;
    }

    let url = format!("file://{}", html_path.display());
    let status = Command::new(chrome)
        .args([
            "--headless",
            "--disable-gpu",
            "--no-pdf-header-footer",
            "--virtual-time-budget=10000",
            &format!("--print-to-pdf={}", pdf_path.display()),
            &url,
        ])
        // Chrome logs crashpad/display-link noise on stderr even on success.
        .stderr(std::process::Stdio::null())
        .status()
        .context("failed to run headless Chrome")?;

    if !status.success() {
        bail!("headless Chrome exited with {status}");
    }
    Ok(())
}

fn render_with_wkhtmltopdf(html_path: &Path, pdf_path: &Path) -> Result<()> {
    let status = Command::new("wkhtmltopdf")
        .args([
            "--page-size",
            "A4",
            "--margin-top",
            "15mm",
            "--margin-right",
            "15mm",
            "--margin-bottom",
            "15mm",
            "--margin-left",
            "15mm",
            "--quiet",
            // Without this, WebKit's smart shrinking misdetects the DPI on
            // Retina Macs and renders ~20% undersized.
            "--disable-smart-shrinking",
            // Screen media keeps decorative .page wrappers at 297mm min-height,
            // which overflows the printable area; print media drops them.
            "--print-media-type",
        ])
        .arg(html_path)
        .arg(pdf_path)
        .status()
        .context("failed to run wkhtmltopdf (is it installed?)")?;

    if !status.success() {
        bail!("wkhtmltopdf exited with {status}");
    }
    Ok(())
}
