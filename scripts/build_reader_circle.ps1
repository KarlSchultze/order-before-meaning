$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

New-Item -ItemType Directory -Force -Path "typst/output" | Out-Null

typst compile `
  "typst/book1-reader.typ" `
  "typst/output/Order_Before_Meaning_Book1_ReaderCircle_v1.pdf"

Write-Host ""
Write-Host "Built: typst/output/Order_Before_Meaning_Book1_ReaderCircle_v1.pdf"
