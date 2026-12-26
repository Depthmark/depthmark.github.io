---
title: How it connects
description: What passes between the Depthmark projects, and which connections exist today.
---

Each project answers one question at one point in a change’s life. The two that aren’t released yet are being built to plug into the two that are.

{{< connections >}}

## What passes between them

| From | To | What passes | Status |
| --- | --- | --- | --- |
| repositories-settings | ci-check | The organization ruleset that makes the check required. One admin repository holds the central rules of both | In design |
| github-sts | ci-logbook | A short-lived, read-only token, so ci-logbook needs no GitHub key of its own | Built in ci-logbook, not released |
| github-sts | ci-logbook | The log of each token exchange, matched to the job that asked | In design |
| [github-sts-action](https://github.com/Depthmark/github-sts-action) | github-sts | The request for a token, from inside a workflow | Released |
