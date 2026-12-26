---
title: github-sts
weight: 3
description: Trades a workload’s identity for a GitHub token limited to one repository and one hour, with at most the permissions its policy allows.
question: What could this run touch?
before: secrets stored beside the workflow
---

A workflow that needs a GitHub token usually gets one from a secret store, valid for months and wider than the job needs. github-sts gives each run its own token, and a policy in the repository says what that token may do.

## What it does

- **Checks who is asking.** The workload proves its identity with an OIDC token, from GitHub Actions, Azure or another issuer you allow.
- **Limits the answer.** The token covers one repository for one hour, with at most the permissions the trust policy lists.
- **Adds organization rules.** Signed Rego bundles can refuse a request that a repository’s own policy allows.
- **Stores no credentials** between requests.

## Where it stops

- It issues GitHub tokens only, wherever the request comes from.
- It can’t take back a personal token that already leaked.
