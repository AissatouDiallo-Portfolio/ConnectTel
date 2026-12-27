-- Aissatou Diallo / ConnectTel
-- SQLite. Valeurs de test en première ligne, NULL autorise tous les groupes ou toutes les familles.
-- A = Pertes évitées (%). B = Coût par appel (€). Entrer les taux en points de pourcentage.
-- Le taux porte sur les mensualités perdues en valeur. Hypothèse de six mois à 55 % de marge. Chaque contrat du périmètre fait l’objet d’un appel.
WITH RECURSIVE
param(exercice,groupe_vise,famille_visee,a,b) AS (VALUES(2025,NULL,NULL,15,3)),
base AS (
 SELECT * FROM Mensuel JOIN param ON SUBSTR(Mois,1,4)=CAST(exercice AS TEXT)
 WHERE (groupe_vise IS NULL OR Groupe=groupe_vise) AND (famille_visee IS NULL OR Famille=famille_visee)
 AND a BETWEEN 0 AND 60 AND b BETWEEN 0 AND 15
)
SELECT SUM(Perdu)*MAX(a)/100.0*6*0.55-SUM(Nombre)*MAX(b) AS Resultat,
       SUM(Nombre)*MAX(b) AS Frais, SUM(Nombre)*MAX(b)/NULLIF(SUM(Perdu)*6*0.55,0) AS Seuil
FROM base;
