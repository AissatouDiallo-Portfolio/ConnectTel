# ConnectTel | Chemins de filtre

Aissatou Diallo / ConnectTel

Les flèches suivent la propagation depuis les tables de référence vers le détail. Une flèche pointillée indique une relation inactive. Les paramètres de scénario peuvent rester sans relation physique.

```mermaid
flowchart LR
  T0["Calendrier"] --> T5["Operations"]
  T1["Entite"] --> T5["Operations"]
  T2["Categorie"] --> T5["Operations"]
  T0["Calendrier"] --> T6["Revue"]
  T1["Entite"] --> T6["Revue"]
  T2["Categorie"] --> T6["Revue"]
```

## Lecture du modèle

Les contrats sont observés une seule fois. Le revenu perdu correspond à la première mensualité de chaque départ.

Le taux porte sur les mensualités perdues en valeur. Hypothèse de six mois à 55 % de marge. Chaque contrat du périmètre fait l’objet d’un appel.

L’identification d’un départ probable ne prouve pas qu’un appel l’aurait évité. Tester l’intervention sur des groupes comparables.

## Habilitations

Les rôles restreignent des périmètres de lecture. Pour tester, ouvrir Modélisation, choisir Afficher comme et activer un seul rôle. Vérifier les totaux, le détail, les exclusions et le comportement après effacement. Les comptes et groupes se gèrent dans le service Power BI si le rapport est publié. Les droits de modification du modèle et les appartenances multiples demandent une vérification distincte.

Le fichier transmis peut être inspecté ou modifié par son destinataire. Les données intégrées à cet exercice sont simulées. Un rôle ne protège pas les copies locales des sources.

## Traçabilité

[Indicateurs et formules](Indicateurs.csv) · [Champs](Champs.csv) · [Relations et clés](Relations.csv) · [Permissions de lecture](Habilitations.csv)

La source de référence est le modèle sémantique du projet PBIP. Les exports Power Query et DAX séparés sont des copies pour lecture. Toute mise à jour impose de versionner les entrées, de rapprocher les agrégats et de rejouer la recette.
