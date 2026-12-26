---
title: ci-check
weight: 2
description: Exécutera chaque vérification d’une demande de tirage dans son propre bac à sable. La première analyse les workflows GitHub Actions avec actionlint, zizmor et poutine.
question: Le workflow lui-même est-il sûr ?
before: quelqu’un qui lit chaque ligne
status: Bientôt disponible
translationStatus: pending-review
---

**Rien n’est encore utilisable ici.** Cette page décrit la conception.

## Ce qu’il fera

- **Exécuter chaque vérification dans son propre bac à sable,** à l’écart des autres vérifications et de vos exécuteurs.
- **Publier un résultat de vérification** sur la demande de tirage, qu’un ruleset peut exiger.
- **Commencer par les workflows.** La première vérification analyse les workflows GitHub Actions avec actionlint, zizmor et poutine.
