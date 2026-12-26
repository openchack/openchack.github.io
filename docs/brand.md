---
title: Brand
description: "Logos, colours and usage rules for openchack and its projects, xscan and cred-share. Download the logo files and colour tokens."
weight: 3
---

# Brand

openchack is a *chack* (Malayalam for sack) of open-source tools, made to give back to the community whose tools we grew up on. The sack is that bag of tools: simple, useful, made to be shared.

The brand is kept small on purpose: shared neutrals for everything, and at most one accent colour per brand, taken from its own mark. This page covers openchack and every project in it: xscan and cred-share.

## openchack

{{< figure src="/brand/openchack-avatar.png" alt="The openchack sack on Ink" width="120" >}}

The sack: Jute, with a Jute-light rim and thread, and an Ink opening.

Write the name as one word, **openchack**, with "open" in the text colour and "chack" in the accent, never in one colour, so it isn't read as "open-c-hack". The site's top bar shows how.

Downloads (the masters, in [`brand/`](https://github.com/openchack/openchack.github.io/tree/main/brand)):

- [Sack (SVG)](/brand/openchack-mark.svg)
- [Avatar, the sack on Ink (SVG)](/brand/openchack-avatar.svg) · [PNG, 512px](/brand/openchack-avatar.png)
- [Favicon (SVG)](/brand/openchack-favicon.svg) · [PNG, 64px](/brand/openchack-favicon.png)
- [Colour tokens (JSON)](/brand/tokens.json) for every brand, in the [W3C Design Tokens](https://www.designtokens.org/) format

## xscan

{{< figure src="https://xscan.openchack.com/images/xscan-avatar.png" alt="The xscan mark on Ink" width="120" >}}

The mark: an X in Teal and Yellow inside a scan frame. The frame and the wordmark are Ink on light backgrounds and Mist on dark.

- Write the name in lower case, **xscan**, as one word, including at the start of a sentence.
- Don't recolour the X. Yellow appears only in the mark and the social card; Teal is the accent everywhere else.

Downloads (the masters, in [xscan's `docs/images/`](https://github.com/openchack/xscan/tree/main/docs/images)):

- Logo with wordmark: [for light backgrounds (SVG)](https://xscan.openchack.com/images/xscan-logo.svg) · [for dark backgrounds (SVG)](https://xscan.openchack.com/images/xscan-logo-dark.svg)
- Mark alone: [for light backgrounds (SVG)](https://xscan.openchack.com/images/xscan-mark.svg) · [for dark backgrounds (SVG)](https://xscan.openchack.com/images/xscan-mark-dark.svg)
- [Avatar, the mark on Ink (SVG)](https://xscan.openchack.com/images/xscan-avatar.svg) · [PNG, 512px](https://xscan.openchack.com/images/xscan-avatar.png)
- [Favicon (SVG)](https://xscan.openchack.com/images/xscan-favicon.svg)
- [Social card (PNG, 1200×630)](https://xscan.openchack.com/images/xscan-social-card.png)

## cred-share

{{< figure src="/brand/cred-share/cred-share-avatar.png" alt="The cred-share mark on Ink" width="120" >}}

The mark: a chat bubble with four password dots, a secret sent over chat. It has no accent colour: the bubble is Ink with Mist dots on light backgrounds, and Mist with Ink dots on dark ones.

- Write the name in lower case with its hyphen, **cred-share**, including at the start of a sentence.
- Keep the mark in Ink and Mist only.

Downloads:

- Mark: [for light backgrounds (SVG)](/brand/cred-share/cred-share-mark.svg) · [for dark backgrounds (SVG)](/brand/cred-share/cred-share-mark-dark.svg)
- [Avatar, the mark on Ink (SVG)](/brand/cred-share/cred-share-avatar.svg) · [PNG, 512px](/brand/cred-share/cred-share-avatar.png)
- [Favicon (SVG, follows the browser's light or dark mode)](/brand/cred-share/cred-share-favicon.svg) · [PNG, 64px](/brand/cred-share/cred-share-favicon.png)

## Colours

### Neutrals, shared by every brand

| | Name | Used for |
|---|---|---|
| {{< swatch "#FFFFFF" >}} | White | Light page |
| {{< swatch "#F2F5F9" >}} | Fog | Light surfaces |
| {{< swatch "#E6EEF6" >}} | Mist | Light lines; text on dark |
| {{< swatch "#5A6B80" >}} | Slate | Muted text on light |
| {{< swatch "#13263F" >}} | Ink | Text on light; surfaces on dark; avatars; code blocks |
| {{< swatch "#1E3A5C" >}} | Line | Lines on dark |
| {{< swatch "#9FB4CC" >}} | Haze | Muted text on dark |
| {{< swatch "#0B1A2E" >}} | Night | Dark page |

### Accents, at most one per brand

| | Name | Used for |
|---|---|---|
| {{< swatch "#A9773F" >}} | Jute | openchack: the sack's body |
| {{< swatch "#D8A866" >}} | Jute-light | openchack: the sack's rim and thread; accent on dark |
| {{< swatch "#8A5C2E" >}} | Jute-deep | openchack: accent on light |
| {{< swatch "#35D0BA" >}} | Teal | xscan: the mark; accent on dark |
| {{< swatch "#0F7B6C" >}} | Teal-deep | xscan: accent on light |
| {{< swatch "#FFCD3C" >}} | Yellow | xscan: the mark and social card only |
| {{< swatch "#13263F" >}} {{< swatch "#E6EEF6" >}} | Ink and Mist | cred-share: no accent of its own; the neutrals |

## Rules

- **Neutrals carry the layout.** The accent is only for links, the second half of the name, and the mark.
- **One accent per brand, or none.** No separate visited-link colour, no gradients, no extra brand colours. A project can use the neutrals alone, as cred-share does.
- **Light and dark.** On light pages, accents use the *-deep* shade; on dark pages, the base or *-light* shade.
- **Readable.** Every text colour is at least 4.5:1 against its background ([WCAG AA](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html)). Check a new pair before using it.
- **Avatars** put the mark on Ink, for every brand, so they read as one family.
- **Code blocks** are Ink on both themes. Callouts keep their usual meaning colours: green for tips, orange for warnings, red for cautions.
- **A new project** reuses the neutrals, picks one accent from its own mark (with a *-deep* shade that passes 4.5:1 on White), and gets a section on this page.

The sites apply all of this through the shared [docs theme](https://github.com/openchack/hugo-docs-theme).
