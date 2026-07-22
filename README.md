# NDSlidedeck

A clean, customizable [Beamer](https://ctan.org/pkg/beamer) presentation theme with University of Notre Dame defaults, loaded with `\usetheme{NDSlidedeck}` (the file is `beamerthemeNDSlidedeck.sty`; beamer requires the `beamertheme` filename prefix, but the theme name does not need "beamer" in it). Designed for academic lectures with heavy mathematical and statistical content. (CTAN package id: `beamertheme-ndslidedeck`.)

The theme lives at [github.com/yelleKneK/NDSlidedeck](https://github.com/yelleKneK/NDSlidedeck). Its colors are generated from the [NDPalette](https://CRAN.R-project.org/package=NDPalette) R package (on CRAN), so slides, TikZ diagrams, and R graphics share one set of colors. It carries the Notre Dame end-zone stripe motif (nine per band, at the brand's 42-degree angle) on the title and closing slides, a switchable header strip, gradient blocks in colors pulled across the palette, and a QR closing frame. It works in both 4:3 and 16:9 (`aspectratio=169`) and in `handout` mode.

> **This is an independent project and is not affiliated with or endorsed by the University of Notre Dame.** The theme ships brand **colors only**; it does not include any Notre Dame logo, monogram, wordmark, or seal. Supply your own marks (see [Title-Page Images](#title-page-images-logos-and-table-of-contents)) and follow your institution's branding and trademark policies. "Notre Dame" and the University's marks are the property of the University of Notre Dame.

## Files

| File | Purpose |
|------|---------|
| `beamerthemeNDSlidedeck.sty` | The theme (`\usetheme{NDSlidedeck}`). Sources its palette from NDPalette. |
| `PsychometricDiagrams.sty` | Optional, standalone companion: opinionated TikZ styles for path/SEM diagrams. Not Notre Dame specific; usable on its own. |
| `example_lecture.tex` | Heavily commented tutorial deck. Copy from it. |
| `references.bib` | The tutorial deck's bibliography (APA style via `apacite`). |
| `example_lecture.pdf` | Rendered preview of the tutorial deck. |
| `example-figure-*.pdf`, `example-logo-*.pdf` | Example image assets used by the tutorial (see [Example and Tutorial](#example-and-tutorial)). |
| `tools/generate_colors.R` | Regenerates the color definitions in both `.sty` files from the NDPalette R package (see [Colors](#colors)). |

## Features

- **Notre Dame visual identity** as defaults (ND Blue and Metallic Gold), fully overridable for any institution.
- **NDPalette colors** built in: the full set of current, tint, and former Notre Dame colors, named to match the R package.
- **Switchable header strip**: four styles (`mini`, `warsaw`, `none`, `blank`), deck-wide with `\ndheader{...}` in the preamble or per slide with the frame option `[ndheader=...]`. The default `mini` is a thin gold-to-blue strip with the current section; `warsaw` restores beamer's two-band mini table of contents; `none` and `blank` strip it away.
- **Color-coded gradient blocks** for Theorem, Definition, Example, Quote, Proof, Derivation, Fact, Warning, and Weblinks, in colors pulled across the NDPalette so the types read as distinct. Each title is a flat (no-shadow) gradient that fades into `NDBlockAccent` (white by default). Each works as an environment or a command.
- **Notre Dame stripe motif**: nine stripes per band at the brand's 42-degree end-zone angle on the title and closing slides (18 stripes and 42 degrees together give 1842, the founding year), reusable with `\NDStripeBand` and removable with the `nostripes` option.
- **Closing frame** (`\NDClosingFrame`) with optional personal page, lab, and GitHub links and an auto-generated QR code, instead of a "Thank you" slide.
- **Automatic item spacing** that vertically fills each slide (disable with `nospreaditems`, or toggle with `\NDtightlists` / `\NDspreadlists`).
- **Title page and table-of-contents helpers**: `\NDTitlePage`, `\NDUniversityLogo` / `\NDLabLogo` (university image left, lab/school image right), and `\NDTOCFrame` with flat, typographic entries (bold Dark Gold numbers, no Warsaw balls).
- **Code listing support** via the `listings` package with clean defaults for R and lavaan syntax.
- **Math packages preloaded**: `bm`, `upgreek` (Symbol), `fixmath`, `amssymb`, `booktabs`, `multicol`, `multirow`.
- **Opinionated path/SEM diagram styles** split into the standalone `PsychometricDiagrams` companion (loaded with the `psychometric` option), so a non-technical talk need not pull them in.

## Installation

First, you need a TeX distribution with Beamer: **[MacTeX](https://tug.org/mactex/)** on a Mac, **[MiKTeX](https://miktex.org)** or **[TeX Live](https://tug.org/texlive/)** on Windows (and TeX Live on Linux). Every package this theme uses ships with a standard full installation, so once you have one of those, there is nothing else to install.

From this project you need two files: `beamerthemeNDSlidedeck.sty` and, only if you draw path/SEM diagrams, `PsychometricDiagrams.sty`. There are two ways to put them where LaTeX can find them.

### The simple way: keep the files next to your document

Copy `beamerthemeNDSlidedeck.sty` (and `PsychometricDiagrams.sty` if you need it) into the **same folder as your `.tex` file**, then write `\usetheme{NDSlidedeck}`. That is all. This works on a Mac, on Windows, and on **Overleaf** (just upload the `.sty` file(s) into the project). Do this if you are working on one presentation or want the theme to travel with the document.

### The permanent way: install once for every document

Put the files in your personal "texmf" folder and every document on that computer can use them. Create the folder shown for your system, copy the `.sty` file(s) into it, and you are done.

**On a Mac,** the folder is:

```
~/Library/texmf/tex/latex/NDSlidedeck/
```

This folder does **not** exist until you create it: MacTeX searches the personal texmf tree but never creates it, so do not be surprised that it is missing. Create it and copy the files in (in Terminal):

```
mkdir -p ~/Library/texmf/tex/latex/NDSlidedeck
cp beamerthemeNDSlidedeck.sty PsychometricDiagrams.sty ~/Library/texmf/tex/latex/NDSlidedeck/
```

(`~/Library` is hidden in Finder; hold Option and open the **Go** menu to reach it.) **TeXShop needs no configuration**: TeXShop typesets with MacTeX underneath, and MacTeX searches this folder automatically, so once the files are there, `\usetheme{NDSlidedeck}` works in TeXShop with no further steps. Do **not** put personal style files in `/usr/local/texlive/`; that folder is the TeX Live distribution itself, and upgrading TeX replaces it.

**On Windows,** the folder is (replace `<you>` with your user name):

```
C:\Users\<you>\texmf\tex\latex\NDSlidedeck\
```

Create that folder in File Explorer and copy the `.sty` file(s) into it. With **TeX Live** nothing more is needed. With **MiKTeX**, open MiKTeX Console once, go to **Settings, Directories**, click **Add** and choose `C:\Users\<you>\texmf`, then go to **Tasks** and click **Refresh file name database**.

(On Linux the folder is `~/texmf/tex/latex/NDSlidedeck/`.)

TeX Live and MacTeX search this personal folder automatically, so no `texhash` is needed. To confirm LaTeX can find the theme, run this in a terminal; it should print the path to the file:

```
kpsewhich beamerthemeNDSlidedeck.sty
```

## Example and Tutorial

`example_lecture.tex` is a worked, heavily commented deck meant to be **copied from**. Each frame demonstrates one capability, and the comment above it says how to use it (and, where useful, how to turn it off or do the opposite). It compiles on any full TeX installation, including Overleaf, because every image it uses ships in this folder. It also demonstrates **APA citations** with the `apacite` package, so build it with `pdflatex; bibtex; pdflatex; pdflatex` (Overleaf runs this automatically):

| Asset | What it shows | Source |
|-------|---------------|--------|
| `example-logo-university.pdf`, `example-logo-lab.pdf` | Placeholder title-page marks (a roundel and a wordmark) for the university slot (left) and the lab/school slot (right). Replace with your own; see [Title-Page Images](#title-page-images-logos-and-table-of-contents) for size and format guidance. | Generated placeholders (not real marks). |
| `example-figure-normal.pdf` | Including a figure with `\includegraphics`. | A standard normal density with its two-tailed critical regions, drawn in R with `nd_color()`. |
| `example-figure-R.pdf` | A figure beside text with the `columns` environment; its colors match the slide. | A forest plot of the Title I Gap (standardized mean differences, *d*) from DMAR's `prime_time_achievement` data, drawn with `scale_color_nd()`. |
| `example-figure-R2.pdf` | A `ggplot2` figure filled with `scale_fill_nd()`, with the code that drew it on the neighboring slide. | Reading achievement by Chapter 1 status, from the same data. |
| `example-figure-R3.pdf` | A second figure stacked beside text on the same slide. | Mean IQ gain by group (95% CIs) in DMAR's `pygmalion` data. |
| `example-figure-swatch.pdf` | The palette itself, drawn by NDPalette's own `show_palette()`. | `show_palette(nd_palette())`. |

The point is that a plot made with `scale_color_nd()` (or DMAR, whose palette reads from NDPalette) uses the same navy/gold/green the theme uses, so figures and slides match.

## Quick Start

Write your lecture:

```latex
\documentclass{beamer}
\usetheme{NDSlidedeck}

\author{Your Name}
\title{Your Lecture Title}
\institute{Your Course or Institution}

\begin{document}
\NDTitlePage
\NDTOCFrame   % optional; two-column table of contents

\frame{
\frametitle{First Slide}
\begin{itemize}
\item First point.
\item Second point.
\end{itemize}
}

\end{document}
```

**Two or more authors from different institutions.** The title page is standard beamer, so mark each author with `\inst{}` and separate them with `\and`; number the matching institutes the same way:

```latex
\author{Ken Kelley\inst{1} \and Jane Coauthor\inst{2}}
\institute{\inst{1}Department of Psychology, University of Notre Dame \and
           \inst{2}Department of Statistics, Other University}
```

The institutes appear, numbered, under the author line. For a single institution, just use `\institute{...}` with no `\inst`.

## Theme Options

```latex
\usetheme[psychometric]{NDSlidedeck}     % Load the PsychometricDiagrams companion
\usetheme[nospreaditems]{NDSlidedeck}    % Items cluster at the top
\usetheme[nopagenumbers]{NDSlidedeck}    % No page numbers in the footer
```

| Option | Default | Effect |
|--------|---------|--------|
| `psychometric` | off | Loads `PsychometricDiagrams.sty` (opinionated path/SEM diagram styles). Alias: `tikz`. |
| `everypicture` | off | With `psychometric`: applies the companion's picture defaults to every `tikzpicture`. |
| `solidblocks` | off | Solid block titles instead of the fade into `NDBlockAccent`. |
| `squarebullets` | off | Filled navy squares for first-level bullets instead of the default navy triangles. (`trianglebullets` names the default explicitly.) |
| `nostripes` | off | Turn off the end-zone stripe bands on the title and closing slides. |
| `nospreaditems` | off | Disables vertical fill between list items. |
| `nopagenumbers` | off | Removes page numbers from the slide footer. |

Item spreading can also be toggled mid-document with `\NDtightlists` and `\NDspreadlists`.

## Header Styles

The strip across the top of each slide has four styles, set with `\ndheader{...}`.

| Style | Effect |
|-------|--------|
| `mini` | **Default.** A thin gold-to-blue gradient strip showing the current section at the left, mirroring the blue-to-gold frame title below it. |
| `warsaw` | Beamer's original two-band mini table of contents (sections over subsections). |
| `none` | No strip; just the frame-title bar. |
| `blank` | No strip and no footer, for a full-bleed slide or a section break. |

To change the **whole deck**, put `\ndheader{...}` in the preamble. To change **one slide**, use the `ndheader` **frame option**; it lasts exactly one frame, so the next slide is back to the deck default:

```latex
\ndheader{warsaw}                  % whole deck (in the preamble)

\begin{frame}[ndheader=none]       % this one slide only
\frametitle{...}
...
\end{frame}

\frame[ndheader=blank]{ ... }      % works in the command form too
```

The frame option is the only way to change a single slide: an `\ndheader` call *inside* the frame body cannot work, because beamer typesets the body into a box before the page and its headline are assembled. (`[ndheader=blank]` also clears the footer; combine it with beamer's own `[plain]` if you want the full slide area as well.)

## Colors

The palette consists of the University's main colors, its secondary and tertiary colors and tints, and several retired colors that are no longer in the brand guide but remain useful for data display. The [NDPalette](https://CRAN.R-project.org/package=NDPalette) R package, available on CRAN, is the single source of truth for these values. The color definitions in both `.sty` files sit between `BEGIN GENERATED COLORS` and `END GENERATED COLORS` markers and are written by:

```
install.packages("NDPalette")             # once, in R (from CRAN)
Rscript tools/generate_colors.R           # rewrite the generated blocks
Rscript tools/generate_colors.R --check   # verify only; errors if stale
```

Run the script from the repository root after any NDPalette release changes a color. R and NDPalette are needed only to regenerate the colors; **using the theme requires no R at all**.

**University primary:** `NDBlue` (#0C2340), `NDMetallicGold` (#AE9142).

**University secondary:** `NDMediumBlue` (#143865), `NDBrightBlue` (#1C4F8F), `NDDarkGold` (#8C7535), `NDBrightGold` (#D39F10), `NDGreen` (#0A843D), `NDLightGreen` (#B3DAC5), `NDDarkSkyBlue` (#C1CDDD).

**Near-white tints** (backgrounds, not data colors): `NDWarmWhite` (#EFE9D9), `NDLightWarmWhite` (#F8F4EC), `NDMediumSkyBlue` (#E1E8F2), `NDLightSkyBlue` (#EDF2F9).

**Former Notre Dame colors** (no longer in the current brand guide): `NDTeal`, `NDMaroon`, `NDPurple`, `NDLightOlive`, `NDDarkOlive`, `NDPaleYellow`, `NDBlack`.

**Utility (not brand colors):** `NDWarningRed` (#CC0000), `NDGray` (#A9ACB5).

## Changing the Color Scheme

Five semantic colors drive the look; redefine any after `\usetheme`:

```latex
\usetheme{NDSlidedeck}

% Example: change the main blue-and-gold to another school's colors
\definecolor{NDPrimary}{HTML}{8C1515}   % chrome: frame titles, header strip, stripes
\definecolor{NDAccent}{HTML}{B6B1A9}    % accent: the gold end of every gradient
```

| Color | Drives | Default |
|-------|--------|---------|
| `NDPrimary` | Frame titles, header strip, section heads, structure, the dark end of every gradient, the stripe motif | ND Blue |
| `NDAccent` | The accent (gold) end of the frame-title and header gradients, and the stripes | Metallic Gold |
| `NDBlockAccent` | The color the block titles fade **into**. Separate on purpose (try white, a light tint, or a brand color). | white |
| `NDText` | Body-text color | ND Blue |
| `NDBlockBody` | Block-body background | Light Warm White |

`NDBlockAccent` is deliberately separate from `NDAccent`: the block titles fade from their signature color into it (white, so they dissolve softly into the block body). Set it to a light tint or a brand color to taste; change `NDPrimary`/`NDAccent` to restyle the chrome without touching the blocks. Because the gradients reference these colors by name, redefining any of them re-colors everything that uses it automatically.

## Custom Environments

Each environment renders as a colored block; the header color distinguishes the type at a glance. Every one can be written as an environment **or** called as a command, and both produce the same block:

```latex
% Environment form
\begin{Definition}{Term}{Body}\end{Definition}

% Command form (handy inside itemize)
\Definition{Term}{Body}
```

Each title bar is a flat (no drop shadow) left-to-right gradient from the block's signature color into `NDBlockAccent` (white by default), so the bar fades softly into the block body while the title text stays readable at the dark left end. The `solidblocks` theme option turns the fade off (solid signature-color titles). The signature colors are pulled across the NDPalette so the types read as distinct rather than several near-navy blues. Blocks are built on `tcolorbox`; native `\begin{block}` blocks are styled to match (solid `NDPrimary` title).

| Environment | Signature Color | Arguments | Usage |
|-------------|-----------------|-----------|-------|
| `Theorem` | ND Blue | 2 (both italic) | `\begin{Theorem}{Line 1}{Line 2}` |
| `Definition` | ND Bright Blue | 2 (first italic) | `\begin{Definition}{Term}{Body}` |
| `Example` | ND Green | 2 (first italic) | `\begin{Example}{Setup}{Body}` |
| `Quote` | ND Dark Sky Blue | 3 | `\begin{Quote}{Text}{Author}{Source}` |
| `Proof` | ND Black | 2 (first is a lead-in) | `\begin{Proof}{}{Body}` |
| `Derivation` | ND Dark Olive | 3 | `\begin{Derivation}{Title}{Line 1}{Line 2}` |
| `Fact` | ND Light Olive | 2 | `\begin{Fact}{Label}{Body}` |
| `Warning` | ND Maroon | 2 (bold lead-in + body) | `\begin{Warning}{Lead-in}{Body}` |
| `Weblink`, `Weblinks` | ND Dark Gold | see below | see below |

Every block gets a different NDPalette color; Dark Sky Blue and Light Olive are light, so the Quote and Fact title text is navy rather than white. Block bodies are set ragged right, like the rest of the theme. `\alert{...}` is **bold bright blue** (bold, so the emphasis survives a grayscale printout); the companions `\alertgold`, `\alertgreen`, and `\alertmaroon` emphasize in other palette colors, also bold. The Warning's first argument is a bold lead-in, set apart from the explanation that follows. Each block is self-contained, so a Definition followed by an Example on the same slide cannot leak styling into each other.

**Web links:**

```latex
% Single link
\Weblink{https://cran.r-project.org}{The Comprehensive R Archive Network}

% Multiple links
\begin{Weblinks}
  \wlink{https://cran.r-project.org}{CRAN}
  \wlink{https://lavaan.ugent.be}{lavaan Project}
\end{Weblinks}
```

## Title-Page Images, Logos, and Table of Contents

The title page takes a **university image** (left) and a **lab, school, or department image** (right). Set either or both in the preamble; `\NDTitlePage` places whatever is set, and the marks appear only on the title slide.

```latex
\NDUniversityLogo{marks/university_mark.pdf}                   % width=4cm default
\NDLabLogo{marks/lab_logo.pdf}                                % width=3.25cm default
\NDLabLogo[width=3.25cm, trim=0 -2.5cm 0 0]{marks/lab.pdf}    % any \includegraphics options

\begin{document}
\NDTitlePage                              % title frame; marks appear only here
\NDTOCFrame                               % "Outline", two columns, flat entries
\NDTOCFrame[Lesson Breakdown by Topic]    % same frame, custom title
```

**What the images should be.** The title slide has a white background and a 42-degree stripe ribbon across the top, so:

- **Format:** a vector **PDF** (or **SVG** converted to PDF) is best; it stays sharp at any size. A high-resolution **PNG** works too. Avoid low-resolution JPGs.
- **Background:** **transparent** (or white). A colored or dark background box will sit as a rectangle on the white slide.
- **Aspect ratio and size:** the university slot defaults to `width=4cm`, the lab slot to `width=3.25cm`; the marks sit on one line near the bottom. A **wide, short wordmark** (roughly 3:1 to 5:1) looks right at the default width; a **square** mark (a seal or roundel) should be sized down (`[width=2cm]`), or it will tower over the line. The bundled placeholders show both shapes.
- **Color:** ideally a version that reads on white. The theme does not tint the marks.
- **Trademarks:** supply your own; do not commit an official university logo to a public repo.

The optional argument passes straight to `\includegraphics`, so `width`, `trim`, and other graphics options work. Layout is controlled by `\NDLogoLineWidth` (default `0.875\paperwidth`) and `\NDLogoRightMargin` (default `0.75cm`); renew either to adjust. For full control, set `\logo{...}` yourself before `\NDTitlePage`.

## Closing Frame

End a talk by pointing people to where they can find you and the materials, rather than a content-free "Thank you" slide. Everything is optional; set only what you want in the preamble, then call `\NDClosingFrame` as the last frame:

```latex
\NDsetwebpage{https://you.example.edu}   % personal page
\NDsetlab{https://your.lab.example.edu}  % lab / group site
\NDsetgithub{yourhandle}                 % shown as github.com/yourhandle
\NDsetqr{https://.../slides}             % QR generated from this URL
% or \NDsetqrimage{qr.pdf}               % use an existing QR image instead
\NDsetqrcaption{Slides and code}         % optional line under the QR

\NDClosingFrame               % no frame title
\NDClosingFrame[Get in Touch] % optional frame title of your choosing
```

The frame lists the author and institute (from `\author` and `\institute`) and whichever links are set, with the QR at the right and the stripe ribbon along the bottom. It keeps the deck's header strip, so it reads as part of the presentation, and it imposes no wording of its own: no "Thank you", and no caption unless you set one. The QR is drawn by the `qrcode` package straight from the URL.

## Conference Footline

For a conference talk, put the venue and date in the footer instead of the bare page number:

```latex
\NDsetvenue{SMEP, October 2026}
```

The venue sits at the left of every frame's footer with the frame count at the right. Respects the `nopagenumbers` option.

## Notre Dame Stripes

The title and closing slides carry a band of **nine** diagonal stripes at **42 degrees**, matching the nine painted in each end zone at Notre Dame Stadium (all angled toward the Golden Dome). The **18** stripes (nine per end zone) and the **42**-degree angle together give **1842**, the year the University was founded. Both bands lean the same way, so the closing slide matches the title. The band is navy and gold and follows `NDPrimary`/`NDAccent`, so it rebrands with the theme. Turn the bands off with the `nostripes` option. Drop a band in anywhere with `\NDStripeBand` (optional height, e.g. `\NDStripeBand[0.6cm]`); it fills the current line width. For a custom full-bleed slide, `\NDTitleStripes` places the band along the top page edge and `\NDBottomStripes` along the bottom edge (they are what `\NDTitlePage` and `\NDClosingFrame` use); both respect `nostripes`.

## Inline Code

`\code{...}` sets inline monospace for a function, package, option, or short snippet inside a sentence (for example, `\code{lavaan}` prints `lavaan`). It is `\texttt` under a name chosen for its meaning rather than its font, so every bit of inline code can be restyled in one place.

| Command | Purpose | Example |
|---------|---------|---------|
| `\code{text}` | Inline monospace code | `\code{lavaan}` |

For a snippet with many special characters (`_ \ { } # $ % &`), `\code` would need each one escaped. Use `\lstinline` from the `listings` package (already loaded), which needs no escaping: `\lstinline|df$x_1 <- y[2]|`. For several lines, use a `lstlisting` block (see below).

`\CC` (a legacy alias of `\code`) and `\CCC` (centered monospace) are kept so older decks keep compiling; new decks should use `\code`.

## Code Listings

The `listings` package is preloaded with R as the default language, light syntax coloring from the ND palette (keywords Bright Blue, strings Green, comments Dark Gold), and `upquote` enabled so straight quotes print exactly as typed (`'` stays `'` instead of becoming a curly quote). Use `\begin{frame}[fragile]` (not `\frame[fragile]{...}`) for slides containing code:

```latex
\begin{frame}[fragile]
\frametitle{lavaan Syntax}
\begin{lstlisting}
  model <- '
    eta =~ y1 + y2 + y3
    eta ~ xi
  '
  fit <- sem(model, data = df, estimator = "ML")
\end{lstlisting}
\end{frame}
```

For model output (an R summary, a console transcript), use the `Routput` style: no syntax coloring and smaller type, so a full `lavaan` or `lm` summary fits on one slide:

```latex
\begin{lstlisting}[style=Routput]
lavaan 0.6-19 ended normally after 35 iterations
...
\end{lstlisting}
```

## Path/SEM Diagrams (PsychometricDiagrams)

`PsychometricDiagrams.sty` is a separate, **standalone, opinionated** set of TikZ styles for path analysis, structural equation modeling, and factor-analytic diagrams. It has nothing to do with Notre Dame: the styles are color-agnostic (they draw in a softened black) and work in any Beamer or plain-LaTeX document, with or without this theme. Improve and reuse it on its own.

Load it through the theme, or directly (also outside the theme):

```latex
\usetheme[psychometric]{NDSlidedeck}
% or, equivalently, anywhere
\usepackage{PsychometricDiagrams}
```

It loads TikZ with the `shapes`, `arrows`, `arrows.meta`, `shadows`, `shadings`, `decorations.pathreplacing`, `positioning`, and `calc` libraries, and defines:

- **Picture defaults**: the `psy` style (stealth arrows, thick lines, softened black; `nd` is kept as an alias). Opt in per picture with `\begin{tikzpicture}[psy]`, or package-wide with `\usepackage[everypicture]{PsychometricDiagrams}`.
- **Flowcharts**: `decision`, `block`, `block1`, `line`.
- **Path/SEM diagrams**: `latent`, `manifest`, `error`, `true`, the variance loops `variance_above`, `variance_below`, `variance_left`, `variance_right`, and the wider covariance loops `covariance_above`, `covariance_below`, each with a `_dotted` variant for fixed or constrained parameters. The variance and covariance loops are double-headed arrows, so use the style alone (no extra `->`).

```latex
\begin{tikzpicture}[psy]
  \node[latent]   (eta) at (0,2) {$\eta$};
  \node[manifest] (y1)  at (0,0) {$y_1$};
  \path[->] (eta) edge (y1.north);
  \path (eta) edge[variance_above] node[above] {$\psi$} (eta);
\end{tikzpicture}
```

Note: the core theme already loads TikZ (via `tcolorbox`, used for the gradient blocks), so `\begin{tikzpicture}` works as soon as the theme is loaded; this companion only adds the path/SEM diagram **styles**.

## Packages Loaded by the Theme

You do **not** need to load these in your lecture files:

`fontenc` (T1), `lmodern`, `amssymb`, `array`, `fixmath`, `multicol`, `multirow`, `hyphenat` (none), `upgreek` (Symbol), `bm`, `booktabs`, `verbatim`, `ragged2e`, `textcomp`, `listings`, `tcolorbox` (`most`), `qrcode`

Beamer itself already provides `amsmath`, `graphicx`, `hyperref`, and `xcolor`. `tcolorbox` (for the gradient blocks) pulls in TikZ, so `\begin{tikzpicture}` works once the theme is loaded; the opinionated path/SEM diagram **styles** still live only in `PsychometricDiagrams.sty`.

## Version

**1.0.0** (2026-07-21), the initial release. Earlier drafts were internal and never published; their history is in the git log. Highlights of what 1.0.0 includes are the Features list above.

## File Structure

```
Beamer_ND_theme/
  beamerthemeNDSlidedeck.sty   The theme (\usetheme{NDSlidedeck})
  PsychometricDiagrams.sty     Optional, standalone path/SEM diagram styles
  example_lecture.tex          Commented tutorial deck
  example_lecture.pdf          Rendered preview
  references.bib               Tutorial bibliography (APA, apacite)
  example-logo-university.pdf  Placeholder title-page logo (university slot)
  example-logo-lab.pdf         Placeholder title-page logo (lab/school slot)
  example-figure-normal.pdf    Example figure (standard normal, ND colors)
  example-figure-R.pdf         Example NDPalette figure (forest plot)
  example-figure-R2.pdf        Example NDPalette figure (density plot)
  example-figure-R3.pdf        Example NDPalette figure (group means, CIs)
  example-figure-swatch.pdf    The palette, via NDPalette's show_palette()
  tools/generate_colors.R      Regenerates the colors from NDPalette
  README.md                    This file
  LICENSE                      MIT License
  .gitignore                   Ignores LaTeX build artifacts
```

## Requirements

- A TeX distribution with Beamer and LaTeX 2020 or later (any current MacTeX, TeX Live, or MiKTeX). See [Installation](#installation) above.

## Distributing This Theme

If you want others to use it, here is a practical, low-maintenance plan. It mirrors how the companion NDPalette R package is shared.

1. **GitHub as the canonical home.** The public repo is [github.com/yelleKneK/NDSlidedeck](https://github.com/yelleKneK/NDSlidedeck): the `.sty` files, `example_lecture.tex` with `references.bib`, the committed `example_lecture.pdf` preview, the example assets, `README.md`, and `LICENSE`, with a tagged release (`v1.0.0`); pin the tag so a later commit cannot silently change your slides. Optionally connect [Zenodo](https://zenodo.org) to mint a citable DOI per release and add a `CITATION.cff`, as with NDPalette.
2. **An Overleaf "open as template" copy link (for students, zero install).** Most students will not install `.sty` files. Build one self-contained Overleaf project (the demo plus the `.sty` files and assets) and share its copy link in the README. Overleaf's own docs steer *unofficial, university-styled presentation templates* to shared copy links rather than the curated Gallery, and note the Gallery may reject such templates, so treat a Gallery submission as an optional bonus, not the plan.
3. **CTAN, only once it is stable and you will maintain it.** Publishing to [CTAN](https://ctan.org/upload) is the one channel that makes `\usetheme{...}` work with no manual install in TeX Live, MiKTeX, and Overleaf. It requires a lowercase, hyphenated package name (this theme is `beamertheme-ndslidedeck`), a README that states the license, a short PDF manual, and a human review on every update, so it carries the most upkeep. Unofficial university themes are established there (for example [`hobete`](https://ctan.org/pkg/hobete) and [`thubeamer`](https://ctan.org/pkg/thubeamer)).

**Short answer:** keep it on GitHub as the source of truth, add an Overleaf copy link for students, and consider CTAN later. See [License and Trademarks](#license-and-trademarks) before publishing.

## Author and Feedback

The ND Theme and the PsychometricDiagrams companion are developed by **Ken Kelley** (<kkelley@nd.edu>), University of Notre Dame. The theme's home is [github.com/yelleKneK/NDSlidedeck](https://github.com/yelleKneK/NDSlidedeck). Suggested updates are requested: please email <kkelley@nd.edu> with improvements, corrections, or ideas, or open an issue or pull request on GitHub.

## License and Trademarks

The theme code is released under the MIT License; see [LICENSE](LICENSE). MIT is accepted by GitHub, Overleaf, and CTAN. (LPPL 1.3c is the more idiomatic LaTeX-package license if you later prefer it for CTAN.)

The MIT license covers **this code only** and conveys no rights in any university's trademarks. When sharing an unofficial university theme:

- **Ship colors, not marks.** This repo bundles brand color values and generic placeholder logos, never an official Notre Dame logo, monogram, wordmark, or seal. Color values are facts and are the safe way a theme "matches" a school.
- **Tell users to supply their own marks.** If a user is entitled to use the official artwork, they obtain it from the University's brand portal and drop it into the logo slots; the decision stays with them.
- **Keep it clearly unofficial and non-commercial.** State plainly that it is not affiliated with or endorsed by the University of Notre Dame, and that "Notre Dame" and its marks belong to the University. Notre Dame actively protects its brand (see the [University branding](https://onmessage.nd.edu/university-branding/) and [licensing](https://licensing.nd.edu/) pages); a free, unofficial, colors-only theme with a clear disclaimer stays in the tolerated lane.
