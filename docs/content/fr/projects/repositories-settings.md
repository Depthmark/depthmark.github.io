---
title: repositories-settings
weight: 1
description: Garde les paramètres des dépôts sous forme de code. Une demande de tirage montre les changements exacts et la fusion les applique. La dérive dont GitHub avertit est signalée, jamais annulée.
question: Par quoi ce changement devait-il passer ?
before: des paramètres changés à la main
translationStatus: pending-review
---

La protection de branche, les revues et les règles de fusion décident de ce qu’un changement doit satisfaire. repositories-settings les garde dans des fichiers YAML du dépôt : changer une règle demande donc une demande de tirage, comme tout autre changement.

## Ce qu’il fait

- **Montre le changement avant qu’il ait lieu.** Une simulation commente les changements exacts sur la demande de tirage, et la fusion les applique.
- **Ne touche qu’à ce que vous déclarez.** Un paramètre que vous ne mentionnez jamais reste tel quel. Une liste que vous déclarez, comme les équipes ou les rulesets, fait autorité.
- **Superpose les règles de l’organisation.** Un dépôt d’administration place des valeurs par défaut sous chaque dépôt et refuse une configuration que sa politique interdit.
- **Refuse les fichiers qui ne sont pas clairs.** Toutes les règles qu’un fichier de paramètres enfreint sont signalées d’un coup, avec leur ligne et leur champ.

## Où il s’arrête

- Un changement fait hors de l’App est journalisé et compté, jamais annulé. Le corriger reste une fusion.
- GitHub n’envoie aucun événement pour certains paramètres, comme les webhooks, les environnements et les variables. La dérive n’y est donc pas signalée.
- Il ne gère que des dépôts sur GitHub.
