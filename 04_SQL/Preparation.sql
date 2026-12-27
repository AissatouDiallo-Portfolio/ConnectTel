-- Aissatou Diallo / ConnectTel
CREATE INDEX IF NOT EXISTS i_date ON Faits(Mois,Groupe,Famille);
CREATE UNIQUE INDEX IF NOT EXISTS i_faits ON Faits(ID);
DROP VIEW IF EXISTS V_Metier;
CREATE VIEW V_Metier AS
 SELECT substr(Mois,1,4) AS Annee, Mois,Groupe,Famille, Nombre, Cible, Alertes, Revenu,Perdu,Coupures FROM Mensuel;
DROP VIEW IF EXISTS V_Revue;
CREATE VIEW V_Revue AS SELECT f.*,s.Score,s.Rang FROM Faits f JOIN Scores s ON f.ID=s.ID;
DROP VIEW IF EXISTS V_Pilotage;
CREATE VIEW V_Pilotage AS
 SELECT Annee,Groupe,
    1.0*(SUM(Cible))/NULLIF(SUM(Nombre),0) AS Indicateur1  -- Résiliations
,
    SUM(Nombre) AS Indicateur2  -- Contrats
,
    SUM(Perdu) AS Indicateur3  -- Revenu perdu
,
    1.0*(SUM(Revenu))/NULLIF(SUM(Nombre),0) AS Indicateur4  -- Forfait moyen
 FROM V_Metier GROUP BY Annee,Groupe;
