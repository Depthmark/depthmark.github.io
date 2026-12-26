---
title: ci-check
weight: 2
description: Will run each check on a pull request in its own sandbox. The first one scans GitHub Actions workflows with actionlint, zizmor and poutine.
question: Is the workflow itself safe to run?
before: someone reading every line
status: Coming soon
---

**Nothing here is usable yet.** This page describes the design.

## What it will do

- **Run each check in its own sandbox,** away from the other checks and from your runners.
- **Report a check run** on the pull request, which a ruleset can require.
- **Start with workflows.** The first check scans GitHub Actions workflows with actionlint, zizmor and poutine.
