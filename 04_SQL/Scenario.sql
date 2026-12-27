-- Aissatou Diallo / ConnectTel
-- Campagne de rappel | contribution nette
-- Régler les hypothèses dans la première ligne de paramètres.
WITH param(part,cout,mois,marge) AS (VALUES(0.15,3,6,0.55)),
base AS (SELECT SUM(Perdu) AS perte, SUM(Nombre) AS contrats FROM V_Metier WHERE Annee='2025')
SELECT perte*part*mois*marge-cout*contrats AS Resultat, cout*contrats AS Frais,
       1.0*cout*contrats/NULLIF(perte*mois*marge,0) AS Seuil FROM param,base;
