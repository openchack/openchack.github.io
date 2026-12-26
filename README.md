# openchack.com

The website of [openchack](https://github.com/openchack): a *chack* (Malayalam for sack) of open-source tools. Published at **https://openchack.com** with GitHub Pages.

## How it works

The same setup as [xscan's docs](https://github.com/openchack/xscan/tree/main/site):

- **Pages are Markdown** in [`docs/`](docs/), with front matter (`title`, `description`, `weight`). `description` becomes the page's meta description; keep it under 160 characters.
- **[Hugo](https://gohugo.io)** builds the site in [`site/`](site/), with the shared [openchack/hugo-docs-theme](https://github.com/openchack/hugo-docs-theme) (a layer over [hugo-book](https://github.com/alex-shpak/hugo-book)) as a Hugo module, the same theme as xscan's docs. [`site/hugo.toml`](site/hugo.toml) mounts `docs/` as the site's content, so there's nothing generated to keep in sync.
- **Found by search engines and AI assistants:** every page gets a meta description, schema.org JSON-LD and a Markdown copy; the site publishes `robots.txt`, `sitemap.xml` and [`llms.txt`](https://openchack.com/llms.txt).
- **Deploys** with [`.github/workflows/pages.yml`](.github/workflows/pages.yml) on every push to `main`. Pull requests build the site without deploying.

## Editing

```sh
make serve   # http://localhost:1313, reloads on change
make build   # what CI runs; output in site/public/
```

Needs Hugo extended 0.164.0 or newer, and Go (for Hugo modules).

To add a project, add `docs/projects/<name>.md` and list it in [`docs/_index.md`](docs/_index.md) and [`docs/projects/_index.md`](docs/projects/_index.md).

## License

[Apache License 2.0](LICENSE).
