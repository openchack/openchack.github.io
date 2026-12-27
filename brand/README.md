# openchack brand

The source files for openchack's brand: the logo masters and the colour
tokens. How to use them is on **https://openchack.com/brand/**
([`docs/brand.md`](../docs/brand.md)).

- `openchack-logo.svg`, `openchack-logo-dark.svg`: the sack with the name, for light and dark backgrounds, the name outlined in Inter Bold.
- `openchack-mark.svg`: the sack.
- `openchack-favicon.svg`, `openchack-favicon.png` (64px): the sack on a square canvas.
- `openchack-avatar.svg`, `openchack-avatar.png` (512px): the sack on Ink, for GitHub and other profiles.
- `cred-share/`: cred-share's logo with its name and its mark, each for light and dark, avatar and favicon. It has no site of its own, so its files live here. xscan's are in its own repository.
- `tokens.json`: every brand colour, in the [W3C Design Tokens](https://www.designtokens.org/) format.

The site serves these files at `/brand/`, and its top bar and favicon use
them, so there's one copy of each.
