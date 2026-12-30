# Depthmark site

The Hugo source of the main Depthmark site. Each product keeps its own docs in its own repository; this site links to them.

To run and check it on your machine, follow [PREVIEW.md](../PREVIEW.md).

- A project's question and description live in the front matter of its page in `docs/content/en/projects/`. Its `weight` is its place in `kit/data/projects.yaml`.
- English is the source. Each page in `docs/content/en/` has its French page at the same path in `docs/content/fr/`, marked `translationStatus: pending-review` until a French reader has reviewed it. The words in the layouts and the diagram are in `docs/i18n/`.
- A project's status, in the lists and in its box of the diagram, comes from its latest GitHub release, read when the site builds. Before its first release it is "Coming soon". `.github/workflows/deploy.yml` publishes every push to `main`, every project's release, and once a day in case a release did not start it.
- A project's first release leaves text to update by hand, in both languages: its page in `projects/`, `_index.md`, `how-it-connects.md`, and the arrows in `docs/layouts/_shortcodes/connections.html` with their words. Once its docs are online, set `docs: true` in `kit/data/projects.yaml`.
- Colours, type, header and footer come from `kit/`, which the projects' docs share. `kit/README.md` says how, and how to preview them together. This site's own styles are in `docs/assets/css/site.css`.
