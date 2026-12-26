---
title: Comment tout s’articule
description: Ce qui passe d’un projet Depthmark à l’autre, et les liens qui existent aujourd’hui.
translationStatus: pending-review
---

Chaque projet répond à une question, à un moment de la vie d’un changement. Les deux qui ne sont pas encore publiés sont conçus pour se brancher sur les deux qui le sont.

{{< connections >}}

## Ce qui passe de l’un à l’autre

| De | Vers | Ce qui passe | État |
| --- | --- | --- | --- |
| repositories-settings | ci-check | Le ruleset d’organisation qui rend la vérification obligatoire. Un seul dépôt d’administration contient les règles centrales des deux | En conception |
| github-sts | ci-logbook | Un jeton temporaire en lecture seule, pour que ci-logbook n’ait besoin d’aucune clé GitHub à lui | Intégré à ci-logbook, non publié |
| github-sts | ci-logbook | Le journal de chaque échange de jeton, associé à la tâche qui l’a demandé | En conception |
| [github-sts-action](https://github.com/Depthmark/github-sts-action) | github-sts | La demande de jeton, depuis un workflow | Publié |
