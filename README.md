# Harshada Enterprises billing

A single-page billing app for Harshada Enterprises: create invoices in the same layout as the business's printed invoice, download them as one-page A4 PDFs, and keep customers, items and invoice history.

**Open it:** https://thekulkarnifactor.github.io/harshada-billing/ (once GitHub Pages is on)

## Where your data is kept
- Opened from this website: invoices are saved **in the browser on that device** (localStorage). Use **Settings → Download backup** regularly, and **Restore from backup** to move data to another phone or computer.
- Opened as the Claude artifact on claude.ai: invoices are saved to your Claude account and sync across devices.

## Files
- `index.html` – the whole app (no build step). PDF export uses html2canvas and jsPDF from cdnjs.
