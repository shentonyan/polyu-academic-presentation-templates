$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot
try {
  foreach ($style in @("classic", "minimal")) {
    1..2 | ForEach-Object {
      & xelatex -interaction=nonstopmode -halt-on-error "$style.tex"
      if ($LASTEXITCODE -ne 0) { throw "XeLaTeX failed for $style" }
    }
  }
} finally { Pop-Location }
