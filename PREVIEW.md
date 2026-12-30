# Run the sites on your machine

This covers the main Depthmark site and the github-sts docs, which share the header, fonts and colours in `kit/`.

## Before you start

You need Hugo (extended), Go, Python 3 and `make`. The github-sts checks also need Node.

The commands below use these two folders. Run this block first in each new terminal, and change the paths if your folders are elsewhere:

```bash
SITE="$HOME/code/depthmark/depthmark.github.io-worktree/main"
STS="$HOME/code/depthmark/github-sts-worktree/shared-design"
```

## See both sites together

Use this to click from the main site into the github-sts docs and back.

```bash
"$SITE/kit/preview.sh" "$STS"
```

Open <http://localhost:1414/>. The github-sts docs are at <http://localhost:1414/github-sts/>, and the French pages are under `/fr/` on each site.

This preview is a copy made when the command starts. After an edit, press Ctrl+C and run it again. The repositories-settings and ci-logbook docs are not part of it, so their links open the published site.

## See one site while you edit it

These two reload the page each time you save, including when you change `kit/`. Ctrl+C stops them.

The github-sts docs, at <http://localhost:1313/github-sts/>:

```bash
make -C "$STS" docs-serve SITE_KIT="$SITE/kit"
```

The main site, at <http://localhost:1313/>:

```bash
hugo server --source "$SITE/docs"
```

If you run both at once, the second one picks another port. Use the address it prints. Links from one site to the other don't work here, so use the preview of both sites for those.

The first command runs Hugo for you. The same thing without `make`:

```bash
HUGO_MODULE_REPLACEMENTS="github.com/Depthmark/depthmark.github.io/kit -> $SITE/kit" hugo server --source "$STS/docs"
```

## Check before you commit

The github-sts docs: build, French and English in step, links, writing style and chart pages. It takes a few seconds and ends without an error when all is well. Lines that say `known drift (baselined)` are expected.

```bash
make -C "$STS" docs-check SITE_KIT="$SITE/kit"
```

The main site: build, then links. It borrows the link checker from github-sts.

```bash
hugo --source "$SITE/docs" --gc --minify --panicOnWarning && python3 "$STS/docs/scripts/check-links.py" --base "$SITE/docs/public"
```

## When something goes wrong

**`Address already in use`, or `Port 1414 is already in use`.** A preview is already running, often in another terminal. Open <http://localhost:1414/> first, because it may be all you need. To see your latest edits, stop it and run the preview again:

```bash
kill $(lsof -tnP -iTCP:1414 -sTCP:LISTEN)
```

**`docs/hugo.yaml imports github.com/Depthmark/depthmark.github.io/kit but docs/go.mod has no pin for it`.** The `SITE_KIT` part is missing from the `make` command. It is needed until the kit is published.

**`does not look like a checkout of`.** `SITE_KIT` points to the wrong folder. It must be the `kit` folder itself, and a path that starts with `~` doesn't work there, so use `$HOME`.

**`warning: local Hugo … CI builds with 0.164.0`.** This is only a reminder that the github-sts workflow uses an older Hugo than yours. The build goes on.
