# ConnectTel · Démonstration web

Aissatou Diallo / ConnectTel

Décompressez le dossier du projet en entier. Ouvrez **index.html** dans un navigateur récent. Les calculs, tableaux, polices et graphiques sont locaux. La démonstration fonctionne sans serveur et sans connexion. Gardez les sous-dossiers voisins pour ouvrir les documents et lire la vidéo.

## Parcours en deux minutes

1. Dans **Vue d’ensemble**, choisissez l’année 2025. Cliquez sur un indicateur pour changer le graphique mensuel. Le repère sur un an compare le même périmètre à l’exercice précédent. Les variations de taux sont exprimées en points.
2. Sélectionnez Partenaires et cliquez sur l’anneau Mobile. La sélection compte 24 départs et 525 € de mensualités perdues. Le canal reste comparé aux trois autres.
3. Ouvrez **Campagne** et cliquez sur la flèche circulaire pour revenir au périmètre initial. Pour toute la cohorte, la campagne coûte 7 776 €. Au taux de préservation initial de 15 %, la contribution nette est de −3 636 €. Passez à 30 % pour obtenir 503 € de contribution nette.
4. Dans **Modèles**, comparez le tri annuel et la sélection des 22 premiers de chaque mois. Choisissez un mois dans la liste pour consulter ses cinq premiers dossiers.
5. Dans **Données**, filtrez le registre et exportez le CSV. Il contient les colonnes sources de toutes les pages de la sélection. Les taux affichés sont recalculés à partir de ces colonnes.
6. **Ressources** regroupe les analyses, le classeur, les supports de présentation, le projet PBIP à vérifier dans Power BI Desktop et une simulation vidéo du rapport Power BI. La création du PBIX reste à effectuer sur un poste équipé de Power BI Desktop.

## Hypothèses et limites

La première hypothèse porte sur une part des mensualités perdues en valeur. La marge sauvegardée correspond à six mensualités à 55 % de marge. Le second curseur fixe le coût d’un appel pour chacun des contrats retenus.

« Rétablir les hypothèses » remet uniquement les deux curseurs à leur position de départ. La flèche circulaire rétablit aussi les filtres. Les réglages restent en mémoire jusqu’au rechargement de la page.

La page Modèles est un test rétrospectif sur l’ensemble de 2025. Les filtres des autres pages n’en modifient pas les indicateurs. Le tri annuel et le tri mensuel utilisent des capacités et des calendriers différents.

| Événement | Cas observés | Retrouvés sur 260 contrôles annuels | Retrouvés sur 264 contrôles mensuels cumulés |
|---|---:|---:|---:|
| Résiliation le mois suivant | 201 | 88 | 88 |

Les données sont simulées. Les éventuels gains chiffrent des hypothèses à tester. Le score mesure un risque, sans établir l’effet d’une intervention.

## Reproductibilité

Le fichier `Parametres.json` décrit les libellés, les indicateurs et les curseurs. Le script `Construire.py` reconstitue les données embarquées à partir des fichiers de `07_Data`. Il vérifie le calendrier, les décomptes de cas et les probabilités classées.

Exécutez ces commandes depuis `02_Web` avec Python 3.9 ou ultérieur. La première vérifie la copie livrée. La seconde écrit une copie supplémentaire pour comparaison, sans remplacer un fichier existant.

```sh
python Construire.py
python Construire.py --sortie verification.js
```

Les données sont figées à la livraison. Modifier un classeur ne met pas à jour automatiquement la démonstration.
