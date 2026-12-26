# Depthmark site kit

The header, footer, fonts, colours, logos and labels shared by the main site and every project's docs. It is a Hugo module and brings the Hextra theme with it.

To use it, a project's docs:

1. Import `github.com/Depthmark/depthmark.github.io/kit` in `hugo.yaml`, in place of Hextra.
2. Set `params.project` to the repository's name. This adds the second row: name, version, sections and search.
3. Give the top-level sections their weights in this order: Get started, Concepts, Integrations, Operations, Reference. The sidebar and the second row both follow them.
4. Keep only their own styles, in `assets/css/site.css`. A `css/custom.css` in the project would replace the kit's.

- The version comes from `assets/release.json`, which a project mounts from its release-please manifest.
- `params.googleSiteVerification` adds the Search Console tag.
- The main site sets no `params.project`, so it has no second row and its search box sits in the first one.
- A site in French links to the French main site and docs. Every project needs its French pages under `/fr/`.
- The list of projects is `data/projects.yaml`, in the order of the marks.

To see the main site and a project's docs together, follow [PREVIEW.md](../PREVIEW.md).

The fonts are Inter, IBM Plex Sans and IBM Plex Mono, under the SIL Open Font License. Their licences are beside them in `static/fonts/`.
