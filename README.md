<p><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/"><img src="visuels/projets.png" width="129" alt="Mes projets"></a> &nbsp; <a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#CT/video"><img src="visuels/lecture.png" width="154" alt="Vidéo Power BI"></a> <a href="09_Note/Synthese.pdf"><img src="visuels/fiche.png" width="147" alt="Synthèse PDF"></a> <a href="#fichiers-et-code"><img src="visuels/sources.png" width="162" alt="Fichiers et code"></a></p>

<img src="visuels/entete.jpg" width="100%" alt="ConnectTel · Faut-il rappeler tous les abonnés ?">

<table><tr><td width="43%"><a href="https://aissatoudiallo-portfolio.github.io/Horizon-Group/#CT/video"><img src="visuels/demo.jpg" width="100%" alt="Voir la vidéo Power BI · ConnectTel"></a></td><td valign="middle"><strong>En 2025, le canal Partenaires perd 72 abonnés sur 648. Avec un appel à 3 € et 15 % du revenu perdu préservé, une campagne auprès de tous les abonnés coûterait davantage que la marge récupérée.</strong><br><br>Je commencerais par le canal Partenaires. Je tirerais au sort les clients à rappeler parmi les abonnés éligibles et je comparerais leurs résiliations à 30 jours et leur marge à six mois à celles du groupe témoin.</td></tr></table>

| Contrats étudiés | Résiliations | Solde simulé à six mois |
| :--- | :--- | :--- |
| **2 592** | **7,8 %** | **−3 636 €** |

Aissatou Diallo · Données simulées · [Télécharger la vidéo MP4](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/14_Videos/CT_PowerBI_Aissatou_Diallo.mp4) · [Rapport détaillé](08_Analyse/Analyse.pdf)

## Ma démarche

Je compare les résiliations et les mensualités perdues par canal. Pour tester le coût d’une campagne, j’applique une marge de 55 % au revenu que les appels préserveraient sur six mois, puis je déduis le coût de chaque appel.

**Point de vigilance**

Le risque de départ d’un abonné ne dit pas si un appel le fera rester. Seul le test permettra d’estimer cet effet.

## Fichiers et code

<a href="https://github.com/AissatouDiallo-Portfolio/ConnectTel/archive/refs/heads/main.zip"><img src="visuels/zip.png" width="152" alt="Télécharger le projet complet en ZIP"></a>

Pour consulter les résultats sans logiciel supplémentaire, ouvrez la synthèse ou la vidéo. Pour explorer les mesures dans Power BI Desktop, décompressez le ZIP Power BI dans un dossier court et ouvrez **Aissatou_Diallo_CT.pbip** en conservant les dossiers associés. La vidéo illustre le fonctionnement attendu du rapport. Les contrôles locaux sont détaillés dans la [fiche de validation](17_Tests/Validation.pdf).

| Ressource | Contenu | Accès |
| --- | --- | --- |
| Synthèse | Décision proposée et principaux chiffres | [PDF](09_Note/Synthese.pdf) |
| Analyse détaillée | Hypothèses, résultats et limites | [PDF](08_Analyse/Analyse.pdf) |
| Power BI | Projet PBIP, modèle et fichiers associés | [ZIP](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/01_BI/CT_BI_Aissatou_Diallo.zip) |
| Guide Power BI | Ouverture du rapport et navigation | [PDF](01_BI/Guide/Guide.pdf) |
| Excel | Classeur de pilotage | [XLSX](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/03_Excel/Pilotage.xlsx) |
| Données Excel | Classeur source | [XLSX](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/03_Excel/Sources.xlsx) |
| SQL | Scenario.sql | [SQL](04_SQL/Scenario.sql) |
| Base SQLite | Données et vues à interroger | [SQLite](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/07_Data/Etude.sqlite) |
| Mesures DAX | Définition et calcul des indicateurs | [DAX](01_BI/DAX/Catalogue.dax) |
| Python | Préparation et analyse | [PY](05_Python/Analyse.py) |
| Notebook | Étapes de calcul et interprétation | [IPYNB](05_Python/Etude.ipynb) |
| Modélisation | Comparaison de modèles et réseau de neurones | [PY](06_DL/Reseau.py) |
| Données | Dictionnaire.csv | [CSV](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/07_Data/Dictionnaire.csv) |
| Présentation | Support de restitution | [PPTX](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/10_Slides/Comite.pptx) |
| Contrôles | Vérifications effectuées et limites | [PDF](17_Tests/Validation.pdf) |
| Vidéo | Aperçu simulé du rapport Power BI | [MP4](https://github.com/AissatouDiallo-Portfolio/ConnectTel/raw/refs/heads/main/14_Videos/CT_PowerBI_Aissatou_Diallo.mp4) |

## Vérifier le résultat

Dans Etude.sqlite, Scenario.sql calcule 7 776 € de frais pour 2 592 appels. À paramètres constants, il faudrait préserver 28,2 % du revenu perdu pour couvrir ces frais.

[Requêtes SQL](04_SQL) · [Scripts Python](05_Python) · [Données](07_Data) · [Documentation Power BI](01_BI) · [Tests](17_Tests)

---

© Aissatou Diallo · [Conditions de réutilisation](NOTICE.md) · [Mes projets](https://aissatoudiallo-portfolio.github.io/Horizon-Group/)
