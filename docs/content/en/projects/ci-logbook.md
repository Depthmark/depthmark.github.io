---
title: ci-logbook
weight: 4
description: Stores the job logs you select, once, and can scan them for secrets. Storage that can’t be rewritten and signed manifests aren’t built yet.
question: Can we show what happened?
before: logs that expire, and memory
---

GitHub deletes job logs after a set time. ci-logbook keeps the ones you choose on your own storage, so they are still there when someone asks about an old run.

## What it does today

- **Stores the job logs you select,** each one once, on a Kubernetes volume.
- **Scans stored logs for secrets,** with the scanners you configure. A finding raises an alert and blocks nothing.
- **Says why a log is missing.** A selected job without a stored log leaves a line with the reason.

## What it will do

- **Record every workflow run,** on any runner.
- **Write selected logs to write-once storage** on Azure, AWS or Google Cloud, with a signed manifest.
- **Compare the archive with GitHub’s audit log,** to show what is missing.

## Where it stops

- It keeps evidence. It doesn’t decide whether a release may ship.
- Until write-once storage is built, anyone who can write to the volume can change or delete a log.
