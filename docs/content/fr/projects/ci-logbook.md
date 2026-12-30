---
title: ci-logbook
weight: 4
description: Stocke une seule fois les journaux de tâches que vous choisissez et peut y chercher des secrets. Le stockage impossible à réécrire et les manifestes signés ne sont pas encore construits.
question: Peut-on montrer ce qui s’est passé ?
before: des journaux qui expirent, et la mémoire
translationStatus: pending-review
---

GitHub supprime les journaux de tâches après un certain temps. ci-logbook garde ceux que vous choisissez sur votre propre stockage : ils sont encore là quand quelqu’un pose une question sur une ancienne exécution.

## Ce qu’il fait aujourd’hui

- **Stocke les journaux de tâches que vous choisissez,** chacun une seule fois, sur un volume Kubernetes.
- **Cherche des secrets dans les journaux stockés,** avec les analyseurs que vous configurez. Un secret trouvé déclenche une alerte et ne bloque rien.
- **Dit pourquoi un journal manque.** Une tâche choisie dont le journal n’est pas stocké laisse une ligne qui donne la raison.

## Ce qu’il fera

- **Consigner chaque exécution de workflow,** sur tout exécuteur.
- **Écrire les journaux choisis dans un stockage non réinscriptible** sur Azure, AWS ou Google Cloud, avec un manifeste signé.
- **Comparer l’archive au journal d’audit de GitHub,** pour montrer ce qui manque.

## Où il s’arrête

- Il garde des preuves. Il ne décide pas si une version peut sortir.
- Tant que le stockage non réinscriptible n’est pas construit, quiconque peut écrire sur le volume peut modifier ou supprimer un journal.
