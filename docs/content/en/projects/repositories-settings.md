---
title: repositories-settings
weight: 1
description: Keeps repository settings as code. A pull request shows the exact changes and the merge applies them. Drift that GitHub signals is reported, never reverted.
question: What did this change have to pass?
before: settings changed by hand
---

Branch protection, reviews and merge rules decide what a change must pass. repositories-settings keeps them in YAML files in the repository, so changing a rule takes a pull request like any other change.

## What it does

- **Shows the change before it happens.** A dry run comments the exact changes on the pull request, and the merge applies them.
- **Touches only what you declare.** A setting you never mention stays as it is. A list you declare, such as teams or rulesets, is authoritative.
- **Layers organization rules.** An admin repository sets defaults under every repository and refuses a configuration its policy forbids.
- **Refuses unclear files.** Every rule a settings file breaks is reported at once, with its line and its field.

## Where it stops

- A change made outside the App is logged and counted, never reverted. Correcting it stays a merge.
- GitHub sends no event for some settings, such as webhooks, environments and variables, so drift there goes unreported.
- It manages repositories on GitHub only.
