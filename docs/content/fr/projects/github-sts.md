---
title: github-sts
weight: 3
description: Échange l’identité d’une charge de travail contre un jeton GitHub limité à un dépôt et à une heure, avec au plus les permissions que sa politique accorde.
question: Que pouvait toucher cette exécution ?
before: des secrets stockés à côté du workflow
translationStatus: pending-review
---

Un workflow qui a besoin d’un jeton GitHub le prend souvent dans un magasin de secrets. Ce jeton reste valide des mois et permet plus que ce que la tâche demande. github-sts donne à chaque exécution son propre jeton, et une politique dans le dépôt dit ce que ce jeton peut faire.

## Ce qu’il fait

- **Vérifie qui demande.** La charge de travail prouve son identité avec un jeton OIDC, de GitHub Actions, d’Azure ou d’un autre émetteur que vous autorisez.
- **Limite la réponse.** Le jeton couvre un seul dépôt pendant une heure, avec au plus les permissions que liste la politique de confiance.
- **Ajoute les règles de l’organisation.** Des bundles Rego signés peuvent refuser une demande que la politique du dépôt autorise.
- **Ne stocke aucun identifiant** entre les demandes.

## Où il s’arrête

- Il n’émet que des jetons GitHub, d’où que vienne la demande.
- Il ne peut pas reprendre un jeton personnel qui a déjà fuité.
