# Example website build

A clickable, structural preview of the proposed MacroFactor Foundation website,
built with Quarto. It mocks up the page structure in the *Foundation site structure*
proposal (draft, 24 November 2026) so colleagues can click through it.

**Live preview:** <https://macrofactor-foundation.github.io/example_website_build/>
(redeployed by GitHub Actions on every push to `main`).

**This is not the production site.** The live site will be WordPress, with project
sites and database explorers as Quarto sites on GitHub Pages. All page content here
is placeholder text.

## Preview locally

Requires [Quarto](https://quarto.org) 1.4 or later. No R or Python is needed: no page executes code.

```sh
quarto preview      # live preview in the browser
quarto render       # build to _site/ (ignored by Git)
```

## Structure

| Section | Folder | Pages |
|---|---|---|
| Home | `index.qmd` | Hero, the four sections, how pages connect |
| Funding | `funding/` | Grants, expressions of interest, current and completed awards; one page per call in `funding/calls/` |
| Projects | `projects/` | Foundation led, Funded, Evidence syntheses, Other; one overview page per project |
| Databases | `databases/` | One overview page per database; Resistance training links out to the [example database hub](https://macrofactor-foundation.github.io/example_database_hub/) |
| Resources | `resources/` | Investigator and interpretation resources (to be scoped), and a blog listing |
| About | `about.qmd` | Single page |
| Project site (mock) | `project-site/` | Stands in for a project's own Quarto site, with its own sidebar |
| Site map | `sitemap.qmd` | Every page in one tree |

## Conventions

- **Platform strip.** A Lua filter (`filters/platform-banner.lua`) adds a strip to the top of
  each page saying where it would live: `platform: wordpress` (the default), `quarto`, or `none`.
- **Status labels.** `[Open]{.mf-tag .open}`, `[Forthcoming]{.mf-tag}`, `[In progress]{.mf-tag}`,
  `[Completed]{.mf-tag}` and `[v1.0]{.mf-tag .rel}` for a released database.
- **Cross-links** between sections sit in a `::: {.mf-related}` box (orange, as in the structure diagram).
- **Theme.** `theme/macrofactor.scss` is the example database hub's MacroFactor Foundation theme,
  with additions for this preview at the end. Logos in `assets/logos/` are the official files;
  don't modify them.
