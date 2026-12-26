---
title: Sachez ce qu’il y a sous chaque version
lead: Depthmark crée des services open source pour les règles, les vérifications, les accès et les traces de la livraison logicielle sur GitHub. Deux sont publiés et deux seront bientôt disponibles.
translationStatus: pending-review
---

## Écrire n’est plus l’étape lente

En septembre 2026, plus de 40 % des demandes de tirage sur GitHub [commençaient par la première ébauche d’un agent](https://github.blog/news-insights/octoverse/octoverse-commits-pushes-reach-new-highs-in-2026-as-developers-build-with-agents/), contre 17 % en mars.

La livraison logicielle s’appuyait sur des personnes. Quelqu’un lisait le diff, quelqu’un connaissait l’auteur et quelqu’un se souvenait de qui avait accès. Cela tenait tant que les changements arrivaient à la vitesse où on les tapait. La revue compte toujours, et il lui faut des règles, des vérifications, des accès et des traces qui suivent le même rythme.

## Quatre questions sous chaque version

Quand la livraison accélère, les réponses qui reposent sur l’habitude et la mémoire ne tiennent plus. Chaque projet est conçu pour en remplacer une par quelque chose que vous pouvez vérifier.

{{< projects >}}

Des charts Helm installent les deux services publiés sur Kubernetes.

## Ce que cela ouvre pour la gouvernance

Quand les règles se trouvent dans la demande de tirage et dans l’exécution, une équipe de plateforme peut encadrer plus de changements sans mettre une file d’attente devant eux.

### Avec les deux projets publiés

- **Fixer les limites une seule fois.** Un dépôt d’administration contient les valeurs par défaut et la politique de votre organisation, et les paramètres qui enfreignent cette politique sont refusés. Dans ces limites, chaque équipe change ses propres paramètres par une demande de tirage.
- **Décider de l’accès à chaque exécution.** Une politique de confiance dit quelle charge de travail reçoit quelles permissions, sur un seul dépôt, pendant une heure. Le workflow ne stocke aucun jeton GitHub que quelqu’un doit renouveler.
- **Relire une règle comme du code.** Les paramètres et les politiques de confiance sont des fichiers dans Git. Une demande de tirage montre qui a proposé un changement, qui l’a approuvé et quand il a été fusionné.
- **Répondre avec des traces.** github-sts tient un journal d’audit des échanges de jetons : qui a demandé, quelle politique a décidé, et le résultat. repositories-settings journalise les changements de paramètres faits sans passer par lui, quand GitHub envoie un événement.

### Quand les deux autres seront publiés

- **Repérer un workflow risqué avant la fusion.** ci-check est conçu pour analyser les fichiers de workflow sur la demande de tirage. Votre organisation choisira si un problème bloque la fusion ou donne seulement un avertissement.
- **Garder les journaux de tâches après leur suppression par GitHub.** En aperçu, ci-logbook stocke déjà les journaux que vous choisissez et peut y chercher des secrets. Le stockage impossible à réécrire n’est pas encore construit.

## Comment les projets s’articulent

Chaque projet répond à une question, à un moment de la vie d’un changement. [Voyez ce qui passe de l’un à l’autre](/how-it-connects).

{{< connections >}}

## S’adapte à votre façon de livrer

- **Tout auteur.** Les règles regardent le changement, qu’une personne, un bot ou un agent l’ait écrit. Seul un contournement que vous accordez y change quelque chose.
- **Tout processus.** Les services se branchent sur les demandes de tirage et les exécutions de workflow. Votre façon de créer des branches, d’approuver et de publier reste votre choix.
- **Tout exécuteur.** Vos tâches peuvent tourner sur les machines de GitHub, les vôtres ou celles d’un fournisseur, si elles peuvent joindre le service. github-sts accepte aussi des charges de travail hors de GitHub Actions, comme Azure DevOps Pipelines.

GitHub est la plateforme que Depthmark prend en charge aujourd’hui. Une autre forge est possible si elle offre les mêmes éléments : une identité pour un service, des jetons temporaires aux permissions étroites et des résultats de vérification sur un changement. Aucune autre forge n’est prise en charge ni prévue.

## Le pipeline est devenu la porte d’entrée

Le 11 mai 2026, un attaquant a publié [84 versions malveillantes de 42 paquets TanStack](https://tanstack.com/blog/npm-supply-chain-compromise-postmortem) en deux vagues, à environ six minutes d’intervalle. Aucun jeton npm n’a été volé. Le code malveillant s’est exécuté dans le workflow de publication du projet, a utilisé l’identité de ce workflow, et npm l’a acceptée.

Passer à des identifiants temporaires était le bon choix, mais cela ne suffisait pas. Une identité dit qui demande. Il faut encore vérifier ce qui a lancé l’exécution, ce qu’elle a le droit de toucher et si elle doit obtenir une réponse.

Depthmark n’aurait pas arrêté cette attaque aujourd’hui, car github-sts émet des jetons GitHub, pas des jetons npm. L’attaquant est entré par un workflow qui exécutait le code d’un inconnu avec la confiance accordée au projet. C’est le genre de workflow que ci-check est conçu pour signaler.

L’ancien problème est toujours là lui aussi. GitGuardian a compté [28,65 millions de nouveaux secrets codés en dur](https://blog.gitguardian.com/the-state-of-secrets-sprawl-2026/) dans les commits publics de GitHub en 2025, soit 34 % de plus que l’année précédente.

## Ce à quoi nous tenons

- **Aucune clé permanente dans les workflows.** Une exécution obtient un accès quand elle prouve qui elle est, et cet accès prend fin dans l’heure.
- **Pas clair veut dire non.** Une politique qui contient une clé inconnue est refusée. Elle n’est pas appliquée à moitié.
- **Les agents proposent, les règles décident.** github-sts fournit des skills qui aident un agent de code à rédiger une politique. L’ébauche passe par la même demande de tirage que celle de n’importe qui.
- **Des preuves que vous vérifiez sans nous.** Les versions de github-sts sont signées et accompagnées d’une provenance SLSA. Vous pouvez donc les vérifier vous-même.

## Où Depthmark s’arrête

- **C’est vous qui l’exploitez.** Les services tournent sur votre infrastructure, chacun avec une clé de GitHub App que vous devez protéger. Une fois que vos tâches obtiennent leurs jetons de github-sts, elles ont besoin qu’il soit disponible.
- **Le projet est jeune.** Les deux projets publiés sont en version 0.x. Lisez les notes de version avant de mettre à jour.
- **Des traces ne sont pas la conformité.** Elles peuvent appuyer un audit. Elles ne vous rendent pas conforme à un référentiel.
- **D’autres portes demandent d’autres serrures.** Depthmark ne protège pas contre un jeton personnel volé, un ordinateur portable compromis ou une dépendance malveillante. Cela revient à votre fournisseur d’identité, à la protection de vos postes et à votre registre de paquets.
