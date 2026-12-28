# Depthmark site

The Hugo source of the main Depthmark site. Each product keeps its own docs in its own repository; this site links to them.

To run and check it on your machine, follow [PREVIEW.md](../PREVIEW.md).

- A project's question and description live in the front matter of its page in `docs/content/en/projects/`. Its `weight` is its place in `kit/data/projects.yaml`.
- English is the source. Each page in `docs/content/en/` has its French page at the same path in `docs/content/fr/`, marked `translationStatus: pending-review` until a French reader has reviewed it. The words in the layouts and the diagram are in `docs/i18n/`.
- A project without a `status` shows the tag of its latest GitHub release, read when the site builds. `.github/workflows/deploy.yml` publishes every push to `main`, every project's release, and once a day in case a release did not start it.
- Colours, type, header and footer come from `kit/`, which the projects' docs share. `kit/README.md` says how, and how to preview them together. This site's own styles are in `docs/assets/css/site.css`.
