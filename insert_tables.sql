SPOOL insert_tables.txt

PROMPT '>> Connexion au schéma DMI'
connect DMI/oracle



PROMPT '>> Insertion des données de test pour exploitation'

-- Sexe
INSERT INTO SEXE VALUES (1, 'Homme');
INSERT INTO SEXE VALUES (2, 'Femme');
COMMIT;

-- Adresse
INSERT INTO ADRESSE_RESIDENCE VALUES (1, '75015', 'Paris', 'Rue', 'Victor Hugo', '12', NULL);
COMMIT;

-- Patient DURANT Philippe
INSERT INTO PATIENT (
  ID_PATIENT, NOM_PATIENT, PRENOM_PATIENT, DATE_NAISSANCE, VILLE_NAISSANCE,
  NATIONALITE, NUM_TEL, PROFESSION, GROUPE_SANGUIN, NUM_SECU, MAIL, ID_SEXE, ID_ADRESSE_RESIDENCE
) VALUES (
  1, 'DURANT', 'PHILIPPE', TO_DATE('1985-03-12', 'YYYY-MM-DD'), 'Paris',
  'Française', '0601020304', 'Cadre', 'A+', '185030204567890', 'philippe.durant@mail.fr', 1, 1
);
COMMIT;

-- Type de professionnel de santé
INSERT INTO TYPE_PROFESSIONEL_SANTE VALUES (1, 'Médecin généraliste');
COMMIT;

-- Service
INSERT INTO SERVICE VALUES (1, 'Urgences', 'Dr Moreau', 101);
COMMIT;

-- Professionnel de santé
INSERT INTO PROFESSIONNEL_DE_SANTE VALUES (12345, 'LAMBERT', 'Sophie', 'Généraliste', 1, 1);
COMMIT;

-- Type de vaccination
INSERT INTO TYPE_VACCINATION VALUES (1, 'COVID-19');
COMMIT;

-- Vaccination
INSERT INTO VACCINATION VALUES (1, TO_DATE('2022-06-01', 'YYYY-MM-DD'), 1, 12345, 1);
COMMIT;

-- Type action de prévention
INSERT INTO TYPE_ACTION_PREVENTION VALUES (1, 'Dépistage diabète');
COMMIT;

-- Action de prévention
INSERT INTO ACTION_PREVENTION VALUES (1, TO_DATE('2023-10-01', 'YYYY-MM-DD'), 1, 1);
COMMIT;

-- Dossier hospitalisation
INSERT INTO DOSSIER_HOSPITALISATION VALUES (
  1, TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_DATE('2024-01-10', 'YYYY-MM-DD'), 'Observation douleurs', 1
);
COMMIT;

-- Type d’établissement hospitalier
INSERT INTO TYPE_ETABLISSEMENT_HOSPITALIER VALUES (1, 'CHU');
COMMIT;

-- Localisation établissement
INSERT INTO LOCALISATION_ETABLISSEMENT_HOSPITALIER VALUES (1, '10 rue Robert Debré', 'Paris', 75019);
COMMIT;

-- Établissement hospitalier
INSERT INTO ETABLISSEMENT_HOSPITALIER VALUES (101, 'ROBERT DEBRE', 500, 1, 1);
COMMIT;

-- Type ordonnance
INSERT INTO TYPE_ORDONNANCE VALUES (1, 'Ordonnance classique');
COMMIT;

-- Ordonnance
INSERT INTO ORDONNANCE VALUES (
  1, TO_DATE('2024-01-02', 'YYYY-MM-DD'), 'Dr Lambert', 'Signé', 1, 1, 1, 12345, 1
);
COMMIT;

-- Type médicament
INSERT INTO TYPE_MEDICAMENT VALUES (1, 'Analgésique');
COMMIT;

-- Médicament
INSERT INTO MEDICAMENT VALUES (1, 'Doliprane', 'Comprimé', 'Orale', 1);
COMMIT;

-- Traitement
INSERT INTO TRAITEMENT VALUES (1, 'Traitement douleur', 2, 3, TO_DATE('2024-01-02', 'YYYY-MM-DD'), 5);
COMMIT;

-- Traitement prescrit par ordonnance
INSERT INTO PRESCRIT_TRAITEMENT VALUES (1, 1);
COMMIT;

-- Traitement nécessite médicament
INSERT INTO NECESSITE_MEDICAMENT VALUES (1, 1);
COMMIT;

-- Dosage
INSERT INTO DOSAGE_POSOLOGIE VALUES (1, 3, 1, 'comprimé');
COMMIT;

-- Administration du médicament selon dosage
INSERT INTO EST_ADMINISTRE_SELON_DOSAGE VALUES (1, 1);
COMMIT;

-- Type acte médical
INSERT INTO TYPE_ACTE_MEDICAL VALUES (1, 'Chirurgie');
INSERT INTO TYPE_ACTE_MEDICAL VALUES (2, 'Consultation simple');
COMMIT;

-- Actes médicaux
INSERT INTO ACTE_MEDICAL VALUES (
  1, 'Opération appendicite', TO_DATE('2024-01-05', 'YYYY-MM-DD'),
  'Appendicectomie', 2, TO_DATE('2024-01-07', 'YYYY-MM-DD'), 'Succès', 'RAS', 1, 1
);
COMMIT;

INSERT INTO ACTE_MEDICAL VALUES (
  2, 'Consultation post-op', TO_DATE('2024-01-20', 'YYYY-MM-DD'),
  'Suivi postopératoire', 1, TO_DATE('2024-01-21', 'YYYY-MM-DD'), 'OK', 'Pas de douleur', 1, 2
);
COMMIT;

PROMPT '>> Fin des insertions'

SPOOL OFF
