---
title: Know what’s under every release
lead: Depthmark builds open-source services for the rules, checks, access and records behind software delivery on GitHub. Two are released and two are coming soon.
---

## Writing stopped being the slow part

By September 2026, more than 40% of pull requests on GitHub [started with an agent’s first draft](https://github.blog/news-insights/octoverse/octoverse-commits-pushes-reach-new-highs-in-2026-as-developers-build-with-agents/), up from 17% in March.

Software delivery used to lean on people. Someone read the diff, someone knew the author, and someone remembered who had access. That held while changes arrived at the speed people typed them. Review still matters, and it needs rules, checks, access and records that keep the same pace.

## Four questions under every release

When delivery speeds up, answers that rest on habit and memory stop holding. Each project is built to replace one of them with something you can check.

{{< projects >}}

Helm charts install the two released services on Kubernetes.

## What this opens up for governance

When the rules sit in the pull request and the run, a platform team can govern more changes without putting a queue in front of them.

### With the two released projects

- **Set the limits once.** An admin repository holds your organization’s defaults and its policy, and settings that break the policy are refused. Within those limits, each team changes its own settings in a pull request.
- **Decide access for each run.** A trust policy says which workload gets which permissions, on one repository, for one hour. The workflow stores no GitHub token that someone has to rotate.
- **Review a rule like code.** Settings and trust policies are files in Git. A pull request shows who proposed a change, who approved it and when it merged.
- **Answer from records.** github-sts keeps an audit log of token exchanges: who asked, which policy decided, and the result. repositories-settings logs setting changes made outside it, when GitHub sends an event for them.

### When the other two are released

- **Catch a risky workflow before it merges.** ci-check is designed to scan workflow files on the pull request. Your organization will choose whether a finding blocks the merge or only warns.
- **Keep job logs after GitHub deletes them.** In preview, ci-logbook already stores the logs you choose and can scan them for secrets. Storage that can’t be rewritten isn’t built yet.

## How the projects connect

Each project answers one question at one point in a change’s life. [See what passes between them](/how-it-connects).

{{< connections >}}

## Fits the way you already deliver

- **Any author.** The rules look at the change, whether a person, a bot or an agent wrote it. Only a bypass you grant changes that.
- **Any process.** The services plug into pull requests and workflow runs. How you branch, approve and release stays your choice.
- **Any runner.** Your jobs can run on GitHub’s machines, your own or a vendor’s, if they can reach the service. github-sts also accepts workloads outside GitHub Actions, such as Azure DevOps Pipelines.

GitHub is the platform Depthmark supports today. Another forge is possible where it offers the same building blocks: an identity for a service, short-lived tokens with narrow permissions, and check results on a change. No other forge is supported or scheduled.

## The pipeline became the way in

On 11 May 2026, an attacker published [84 malicious versions of 42 TanStack packages](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem) in two batches, about six minutes apart. No npm token was stolen. The malicious code ran inside the project’s own release workflow, used that workflow’s identity, and npm accepted it.

Moving to short-lived credentials was right, and it wasn’t enough. An identity says who is asking. Something still has to check what started the run, what it is allowed to touch, and whether it should get an answer at all.

Depthmark wouldn’t have stopped that attack today, because github-sts issues GitHub tokens, not npm ones. The attacker got in through a workflow that ran a stranger’s code with the project’s trust. That is the kind of workflow ci-check is being designed to flag.

The older problem is still here too. GitGuardian counted [28.65 million new hardcoded secrets](https://blog.gitguardian.com/the-state-of-secrets-sprawl-2026/) in public GitHub commits in 2025, 34% more than the year before.

## What we hold to

- **No standing keys in workflows.** A run gets access when it proves who it is, and that access ends within the hour.
- **Unclear means no.** A policy with an unknown key is refused. It isn’t half applied.
- **Agents propose, rules decide.** github-sts ships skills that help a coding agent draft a policy. The draft goes through the same pull request as anyone’s.
- **Proof you can check without us.** github-sts releases are signed and carry SLSA provenance, so you can verify them yourself.

## Where Depthmark stops

- **You run it.** The services run on your infrastructure, each with a GitHub App key that is yours to protect. Once your jobs get their tokens from github-sts, they need it to be up.
- **It’s early.** Both released projects are at version 0.x. Read the release notes before you upgrade.
- **Records aren’t compliance.** They can support an audit. They don’t make you compliant with a framework.
- **Other doors need other locks.** Depthmark doesn’t protect against a stolen personal token, a compromised laptop or a malicious dependency. Those need your identity provider, your endpoint protection and your package registry.
