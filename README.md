# CEMCS Beamer Theme

A Chinese-optimized Beamer presentation theme based on [Metropolis (mtheme)](https://github.com/matze/mtheme), with Source Han Sans SC for titles and LXGW WenKai for body text.

## Quick Start

```latex
\documentclass{beamer}
\usetheme{CEMCS}

\usepackage{graphicx}
\graphicspath{{./assets/}}  % logo 路径

\title{Your Title}
\subtitle{Your Subtitle}
\date{\today}
\author{Your Name}
\institute{Your Institute}
\titlegraphic{\includegraphics[width=0.6\textwidth]{logo_title.png}}

\begin{document}
\maketitle

\section{Introduction}
\begin{frame}{Frame Title}
  Content here.
\end{frame}

\begin{frame}[standout]{Thank You}
  谢谢！
\end{frame}
\end{document}
```

## Font Dependencies

Install via Homebrew:

```bash
brew install font-source-han-sans font-lxgw-wenkai font-jetbrains-mono
```

| Font | Usage |
|---|---|
| Source Han Sans SC | Titles, frame titles, section headings |
| LXGW WenKai | Body text |
| JetBrains Mono | Monospace / code |

## Color Palette

| Role | Hex |
|---|---|
| Primary (titles, thin rule) | `#1A365D` |
| Emphasis (block titles, links) | `#2B6CB0` |
| Alert | `#E53E3E` |

## Compilation

Requires XeLaTeX (two passes for navigation):

```bash
make        # builds both demo/demo.pdf (16:9) and demo/demo-43.pdf (4:3)
make clean  # removes build artifacts
```

Or manually:

```bash
xelatex -output-directory=demo -interaction=nonstopmode demo/demo.tex    # 16:9
xelatex -output-directory=demo -interaction=nonstopmode demo/demo-43.tex # 4:3
```

## File Structure

```
CEMCS/
├── sty/
│   ├── beamerthemeCEMCS.sty         # Main theme
│   ├── beamerinnerthemeCEMCS.sty    # Title page, blocks, items
│   ├── beamerouterthemeCEMCS.sty         # Pgfkeys, numbering, progress bar, appendix + module loader
│   ├── beamerouterthemeCEMCS-headline.sty      # Headline templates
│   ├── beamerouterthemeCEMCS-footline.sty       # Footline & frame footer templates
│   ├── beamerouterthemeCEMCS-frametitle-logo.sty   # Frametitle logo template
│   ├── beamerouterthemeCEMCS-frametitle-continuation.sty  # Frametitle continuation template
│   └── beamerouterthemeCEMCS-frametitle-standout.sty  # Frametitle standout template
│   ├── beamercolorthemeCEMCS.sty    # Color definitions
│   └── beamerfontthemeCEMCS.sty     # Font configuration
├── assets/
│   ├── logo.png                     # Square logo (174×172) — footer
│   └── logo_title.png               # Horizontal logo (612×112) — title page
├── demo/
│   └── demo.tex                     # Example presentation
├── Makefile
└── README.md
```

## Customization

### Replace logos

Replace `assets/logo.png` and `assets/logo_title.png` with your own images (keep filenames and approximate sizes).

### Adjust colors

Edit `sty/beamercolorthemeCEMCS.sty`:

```latex
\definecolor{CEMCSDarkBlue}{HTML}{1A365D}   % main
\definecolor{CEMCSLightBlue}{HTML}{2B6CB0}  % accent
\definecolor{CEMCSRed}{HTML}{E53E3E}        % alert
```

### Theme options

```latex
\usetheme[
  block=fill,          % filled block backgrounds (default: transparent)
  background=dark,     % dark background mode
  numbering=fraction,  % show "page/total" instead of just page number
  titleformat plain=smallcaps,
]{CEMCS}
```

### Full-bleed background images

Place a full-bleed image behind any frame with `\fullbleedimg`:

```latex
\begin{frame}[plain]{Title}
  \fullbleedimg{timeline_param.png}
\end{frame}
```

The image file (with extension) is resolved via `\graphicspath`, defaulting to `./assets/`.
Pre-crop images to match the slide's aspect ratio (16:9 or 4:3) so the fill is distortion-free.

## Notes

- The font fallback in `beamerfontthemeCEMCS.sty` will attempt to use Fira Sans if the Chinese fonts are not found.
- The `SourceHanSansSC(0)/m/it` font warning is harmless — Source Han Sans SC has no italic variant.
- Asset images (logo.png, logo_title.png) are searched relative to the document's `\graphicspath`.

## Development

- Read `docs/commit-rules` before commiting