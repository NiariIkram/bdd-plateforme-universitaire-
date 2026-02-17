-- ===================================
-- SUPPRESSION DES TABLES EXISTANTES
-- ===================================
DROP TABLE IF EXISTS Porte;
DROP TABLE IF EXISTS A_Lieu_Dans;
DROP TABLE IF EXISTS Encadre;
DROP TABLE IF EXISTS Enseigne;
DROP TABLE IF EXISTS Note;
DROP TABLE IF EXISTS Inscription;
DROP TABLE IF EXISTS Examen;
DROP TABLE IF EXISTS Cours;
DROP TABLE IF EXISTS Salle;
DROP TABLE IF EXISTS Enseignant;
DROP TABLE IF EXISTS Etudiant;

-- ===================================
-- CREATION DES TABLES
-- ===================================
CREATE TABLE Etudiant (
    num_etudiant INTEGER PRIMARY KEY,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    adresse TEXT,
    date_naissance TEXT
);

CREATE TABLE Enseignant (
    id_enseignant INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    telephone TEXT,
    bureau TEXT
);

CREATE TABLE Salle (
    id_salle INTEGER PRIMARY KEY AUTOINCREMENT,
    nom_salle TEXT NOT NULL,
    capacite INTEGER
);

CREATE TABLE Cours (
    id_cours INTEGER PRIMARY KEY AUTOINCREMENT,
    libelle TEXT NOT NULL,
    credits INTEGER,
    periode TEXT,
    id_enseignant INTEGER,
    FOREIGN KEY(id_enseignant) REFERENCES Enseignant(id_enseignant) ON DELETE 
SET NULL);

CREATE TABLE Examen (
    id_examen INTEGER PRIMARY KEY AUTOINCREMENT,
    date_examen TEXT NOT NULL,
    type_examen TEXT,
    semestre TEXT,
    id_cours INTEGER NOT NULL,
    FOREIGN KEY(id_cours) REFERENCES Cours(id_cours) ON DELETE CASCADE
);

CREATE TABLE Inscription (
    id_inscription INTEGER PRIMARY KEY AUTOINCREMENT,
    num_etudiant INTEGER NOT NULL,
    id_cours INTEGER NOT NULL,
    date_inscription TEXT,
    FOREIGN KEY(num_etudiant) REFERENCES Etudiant(num_etudiant) ON DELETE CASCADE,
    FOREIGN KEY(id_cours) REFERENCES Cours(id_cours) ON DELETE CASCADE
);


CREATE TABLE Note (
    id_note INTEGER PRIMARY KEY AUTOINCREMENT,
    valeur REAL,
    num_etudiant INTEGER NOT NULL,
    id_examen INTEGER NOT NULL,
    FOREIGN KEY(num_etudiant) REFERENCES Etudiant(num_etudiant) ON DELETE CASCADE,
    FOREIGN KEY(id_examen) REFERENCES Examen(id_examen) ON DELETE CASCADE
);

CREATE TABLE Porte (
    id_examen INTEGER NOT NULL,
    id_salle INTEGER NOT NULL,
    PRIMARY KEY (id_examen, id_salle),
    FOREIGN KEY(id_examen) REFERENCES Examen(id_examen) ON DELETE CASCADE,
    FOREIGN KEY(id_salle) REFERENCES Salle(id_salle) ON DELETE CASCADE
);

CREATE TABLE A_Lieu_Dans (
    id_cours INTEGER NOT NULL,
    id_salle INTEGER NOT NULL,
    PRIMARY KEY (id_cours, id_salle),
    FOREIGN KEY(id_cours) REFERENCES Cours(id_cours) ON DELETE CASCADE,
    FOREIGN KEY(id_salle) REFERENCES Salle(id_salle) ON DELETE CASCADE
);

CREATE TABLE Encadre (
    id_examen INTEGER NOT NULL,
    id_enseignant INTEGER NOT NULL,
    PRIMARY KEY (id_examen, id_enseignant),
    FOREIGN KEY(id_examen) REFERENCES Examen(id_examen) ON DELETE CASCADE,
    FOREIGN KEY(id_enseignant) REFERENCES Enseignant(id_enseignant) ON DELETE CASCADE
);

CREATE TABLE Enseigne (
    id_cours INTEGER NOT NULL,
    id_enseignant INTEGER NOT NULL,
    PRIMARY KEY (id_cours, id_enseignant),
    FOREIGN KEY(id_cours) REFERENCES Cours(id_cours) ON DELETE CASCADE,
    FOREIGN KEY(id_enseignant) REFERENCES Enseignant(id_enseignant) ON DELETE CASCADE
);
ALTER TABLE Inscription
ADD COLUMN date_annulation TEXT;

-- ===================================
-- INSERTIONS DE DONNÉES
-- ===================================
-- ETUDIANTS
INSERT INTO Etudiant (num_etudiant, nom, prenom, email, adresse, date_naissance) VALUES
(20230001,'Dupont','Marie','marie.dupont@example.com','12 rue des Fleurs','2001-05-12'),
(20230002,'Benali','Sofiane','sofiane.benali@example.com','45 avenue Ahmed','2000-11-03'),
(20230003,'Martin','Julie','julie.martin@example.com','78 boulevard Sud','2002-02-20'),
(20230004,'Durand','Alice','alice.durand@example.com','12 rue des Fleurs','2002-03-15'),
(20230005,'Morel','Lucas','lucas.morel@example.com','45 avenue Victor Hugo','2001-11-08'),
(20230006,'Petit','Emma','emma.petit@example.com','78 boulevard des Lumières','2003-01-20'),
(20230007,'Roux','Nathan','nathan.roux@example.com','5 chemin des Roses','2002-07-12'),
(20230008,'Fournier','Chloé','chloe.fournier@example.com','33 rue du Parc','2001-12-02'),
(20230009,'Garcia','Louis','louis.garcia@example.com','18 avenue République','2000-09-30'),
(20230010,'Lemoine','Julie','julie.lemoine@example.com','9 impasse du Soleil','2002-05-09'),
(20230011,'Blanc','Maxime','maxime.blanc@example.com','102 rue Centrale','2001-10-22'),
(20230012,'Faure','Camille','camille.faure@example.com','27 rue des Écoles','2003-04-01'),
(20230013,'Gauthier','Thomas','thomas.gauthier@example.com','14 rue du Stade','2000-06-11'),
-- AJOUT DE NOUVEAUX ÉTUDIANTS POUR ARRIVER À 55
(20230014,'Diallo','Amina','amina.diallo@example.com','10 rue du Marché','2001-08-12'),
(20230015,'Nguyen','Bao','bao.nguyen@example.com','22 rue des Lilas','2002-02-08'),
(20230016,'Khaled','Yanis','yanis.khaled@example.com','14 avenue Sud','2003-01-18'),
(20230017,'Lopez','Sara','sara.lopez@example.com','71 rue Verte','2001-09-01'),
(20230018,'Smith','John','john.smith@example.com','8 impasse Bleu','2000-07-11'),
(20230019,'Mendes','Carla','carla.mendes@example.com','29 route Est','2002-04-03'),
(20230020,'Said','Nadia','nadia.said@example.com','92 avenue Nord','2001-03-25'),
(20230021,'Costa','Rui','rui.costa@example.com','4 cour Soleil','2003-10-02'),
(20230022,'Haddad','Samir','samir.haddad@example.com','18 rue Marine','2000-12-09'),
(20230023,'Baron','Léa','lea.baron@example.com','3 rue Pierre','2002-11-12'),
(20230024,'Da Silva','Tiago','tiago.silva@example.com','7 rue Lumière','2001-06-19'),
(20230025,'Ferreira','Inès','ines.ferreira@example.com','19 rue Vallon','2001-05-17'),
(20230026,'Ahmed','Maya','maya.ahmed@example.com','90 rue Rivière','2003-02-21'),
(20230027,'Moretti','Matteo','matteo.moretti@example.com','49 rue Ouest','2002-08-10'),
(20230028,'Perez','Julia','julia.perez@example.com','8 allée Bleue','2000-10-15'),
(20230029,'Benabdel','Rayane','rayane.benabdel@example.com','31 rue Nord','2002-01-13'),
(20230030,'Robert','Camille','camille.robert@example.com','42 rue Parc','2003-04-05'),
(20230031,'Schmitt','Leo','leo.schmitt@example.com','51 rue Centre','2001-07-28'),
(20230032,'Moreno','Alicia','alicia.moreno@example.com','27 avenue Jean','2002-09-20'),
(20230033,'Petit','Yann','yann.petit@example.com','6 rue Aube','2003-05-19'),
(20230034,'Brown','Kevin','kevin.brown@example.com','17 avenue Plage','2000-03-11'),
(20230035,'Santos','Marta','marta.santos@example.com','52 rue Vent','2001-05-26'),
(20230036,'Gomez','Elisa','elisa.gomez@example.com','19 rue Sable','2002-12-01'),
(20230037,'Harris','Alex','alex.harris@example.com','29 rue Neuve','2003-06-05'),
(20230038,'Dubois','Elsa','elsa.dubois@example.com','83 rue Est','2001-01-09'),
(20230039,'Richard','Maël','mael.richard@example.com','2 rue Grands','2003-08-30'),
(20230040,'Leroux','Eva','eva.leroux@example.com','20 avenue Sud','2000-10-22'),
(20230041,'Bernard','Lina','lina.bernard@example.com','12 rue Nord','2002-03-29'),
(20230042,'Joly','Noah','noah.joly@example.com','14 rue Nord','2001-02-17'),
(20230043,'Fischer','Ana','ana.fischer@example.com','32 rue Fleur','2003-12-12'),
(20230044,'Charvet','Omar','omar.charvet@example.com','16 rue Bois','2002-01-03'),
(20230045,'Renard','Julie','julie.renard@example.com','9 rue Neige','2001-07-14'),
(20230046,'Moreau','Isaac','isaac.moreau@example.com','21 rue Beau','2003-03-10'),
(20230047,'Cohen','Sarah','sarah.cohen@example.com','72 rue Lac','2001-09-05'),
(20230048,'Diallo','Moussa','moussa.diallo@example.com','15 rue Vent','2002-11-09'),
(20230049,'Dupuis','Emma','emma.dupuis@example.com','13 rue Feu','2003-04-17'),
(20230050,'Dos Santos','Luiz','luiz.dossantos@example.com','7 rue Croissant','2001-05-07'),
(20230051,'Laurent','Chloé','chloe.laurent@example.com','35 rue Village','2002-10-16'),
(20230052,'Zhang','Wei','wei.zhang@example.com','5 rue Temple','2003-11-25'),
(20230053,'Kim','Eunji','eunji.kim@example.com','45 rue Ciel','2001-06-01'),
(20230054,'Singh','Ravi','ravi.singh@example.com','24 rue Falaise','2000-09-04'),
(20230055,'Garner','Amy','amy.garner@example.com','29 rue Ventoux','2002-12-06');
-- ENSEIGNANTS
INSERT INTO Enseignant (nom, prenom, email, telephone, bureau) VALUES
('Lemoine','Paul','paul.lemoine@example.com','0658791234','B215'),
('Rahmani','Khaled','khaled.rahmani@example.com','0791256478','A102'),
('Dupuis', 'Claire', 'claire.dupuis@example.com', '0612345678', 'C101'),
('Bensaid','Laura','laura.bensaid@example.com','0677889900','D201'),
('Othman','Karim','karim.othman@example.com','0677001122','E302');

-- SALLES
INSERT INTO Salle (nom_salle, capacite) VALUES
('Amphi A',120),
('Salle 12',35),
('Salle Informatique',25);

-- COURS
INSERT INTO Cours (libelle, credits, periode, id_enseignant) VALUES
('Bases de données',6,'S1',1),
('Programmation Python',5,'S1',2),
('Mathématiques 2',4,'S2',1);



-- EXAMENS
INSERT INTO Examen (date_examen, type_examen, semestre, id_cours) VALUES
('2025-01-20','Final','S1',1),
('2025-01-25','CC','S1',2),
('2025-06-10','TP','S2',3),
('2025-03-10','CC','S1',1),
('2025-04-02','TP','S1',1),
('2025-02-12','CC','S1',2),
('2025-03-28','Projet','S1',2),
('2025-07-01','CC','S2',3),
('2025-07-15','Oral','S2',1);

-- INSCRIPTIONS
INSERT INTO Inscription (num_etudiant, id_cours, date_inscription, date_annulation)
VALUES (20230001, 1, '2024-10-01', '2025-11-01');
-- INSCRIPTIONS POUR LES 55 ETUDIANTS (tous inscrits aux 3 cours)
-- COURS 1
INSERT INTO Inscription (num_etudiant, id_cours, date_inscription, date_annulation) VALUES
(20230001, 1, '2024-10-01', NULL),
(20230002, 1, '2024-10-01', NULL),
(20230003, 1, '2024-10-01', NULL),
(20230004, 1, '2024-10-01', NULL),
(20230005, 1, '2024-10-01', NULL),
(20230006, 1, '2024-10-01', NULL),
(20230007, 1, '2024-10-01', NULL),
(20230008, 1, '2024-10-01', NULL),
(20230009, 1, '2024-10-01', NULL),
(20230010, 1, '2024-10-01', NULL),
(20230011, 1, '2024-10-01', NULL),
(20230012, 1, '2024-10-01', NULL),
(20230013, 1, '2024-10-01', NULL),
(20230014, 1, '2024-10-01', NULL),
(20230015, 1, '2024-10-01', NULL),
(20230016, 1, '2024-10-01', NULL),
(20230017, 1, '2024-10-01', NULL),
(20230018, 1, '2024-10-01', NULL),
(20230019, 1, '2024-10-01', NULL),
(20230020, 1, '2024-10-01', NULL),
(20230021, 1, '2024-10-01', NULL),
(20230022, 1, '2024-10-01', NULL),
(20230023, 1, '2024-10-01', NULL),
(20230024, 1, '2024-10-01', NULL),
(20230025, 1, '2024-10-01', NULL),
(20230026, 1, '2024-10-01', NULL),
(20230027, 1, '2024-10-01', NULL),
(20230028, 1, '2024-10-01', NULL),
(20230029, 1, '2024-10-01', NULL),
(20230030, 1, '2024-10-01', NULL),
(20230031, 1, '2024-10-01', NULL),
(20230032, 1, '2024-10-01', NULL),
(20230033, 1, '2024-10-01', NULL),
(20230034, 1, '2024-10-01', NULL),
(20230035, 1, '2024-10-01', NULL),
(20230036, 1, '2024-10-01', NULL),
(20230037, 1, '2024-10-01', NULL),
(20230038, 1, '2024-10-01', NULL),
(20230039, 1, '2024-10-01', NULL),
(20230040, 1, '2024-10-01', NULL),
(20230041, 1, '2024-10-01', NULL),
(20230042, 1, '2024-10-01', NULL),
(20230043, 1, '2024-10-01', NULL),
(20230044, 1, '2024-10-01', NULL),
(20230045, 1, '2024-10-01', NULL),
(20230046, 1, '2024-10-01', NULL),
(20230047, 1, '2024-10-01', NULL),
(20230048, 1, '2024-10-01', NULL),
(20230049, 1, '2024-10-01', NULL),
(20230050, 1, '2024-10-01', NULL),
(20230051, 1, '2024-10-01', NULL),
(20230052, 1, '2024-10-01', NULL),
(20230053, 1, '2024-10-01', NULL),
(20230054, 1, '2024-10-01', NULL),
(20230055, 1, '2024-10-01', NULL);


-- COURS 2
INSERT INTO Inscription (num_etudiant, id_cours, date_inscription, date_annulation) VALUES
(20230001, 2, '2024-10-02', NULL),
(20230002, 2, '2024-10-02', NULL),
(20230003, 2, '2024-10-02', NULL),
(20230004, 2, '2024-10-02', NULL),
(20230005, 2, '2024-10-02', NULL),
(20230006, 2, '2024-10-02', NULL),
(20230007, 2, '2024-10-02', NULL),
(20230008, 2, '2024-10-02', NULL),
(20230009, 2, '2024-10-02', NULL),
(20230010, 2, '2024-10-02', NULL),
(20230011, 2, '2024-10-02', NULL),
(20230012, 2, '2024-10-02', NULL),
(20230013, 2, '2024-10-02', NULL),
(20230014, 2, '2024-10-02', NULL),
(20230015, 2, '2024-10-02', NULL),
(20230016, 2, '2024-10-02', NULL),
(20230017, 2, '2024-10-02', NULL),
(20230018, 2, '2024-10-02', NULL),
(20230019, 2, '2024-10-02', NULL),
(20230020, 2, '2024-10-02', NULL),
(20230021, 2, '2024-10-02', NULL),
(20230022, 2, '2024-10-02', NULL),
(20230023, 2, '2024-10-02', NULL),
(20230024, 2, '2024-10-02', NULL),
(20230025, 2, '2024-10-02', NULL),
(20230026, 2, '2024-10-02', NULL),
(20230027, 2, '2024-10-02', NULL),
(20230028, 2, '2024-10-02', NULL),
(20230029, 2, '2024-10-02', NULL),
(20230030, 2, '2024-10-02', NULL),
(20230031, 2, '2024-10-02', NULL),
(20230032, 2, '2024-10-02', NULL),
(20230033, 2, '2024-10-02', NULL),
(20230034, 2, '2024-10-02', NULL),
(20230035, 2, '2024-10-02', NULL),
(20230036, 2, '2024-10-02', NULL),
(20230037, 2, '2024-10-02', NULL),
(20230038, 2, '2024-10-02', NULL),
(20230039, 2, '2024-10-02', NULL),
(20230040, 2, '2024-10-02', NULL),
(20230041, 2, '2024-10-02', NULL),
(20230042, 2, '2024-10-02', NULL),
(20230043, 2, '2024-10-02', NULL),
(20230044, 2, '2024-10-02', NULL),
(20230045, 2, '2024-10-02', NULL),
(20230046, 2, '2024-10-02', NULL),
(20230047, 2, '2024-10-02', NULL),
(20230048, 2, '2024-10-02', NULL),
(20230049, 2, '2024-10-02', NULL),
(20230050, 2, '2024-10-02', NULL),
(20230051, 2, '2024-10-02', NULL),
(20230052, 2, '2024-10-02', NULL),
(20230053, 2, '2024-10-02', NULL),
(20230054, 2, '2024-10-02', NULL),
(20230055, 2, '2024-10-02', NULL);


-- COURS 3
INSERT INTO Inscription (num_etudiant, id_cours, date_inscription, date_annulation) VALUES
(20230001, 3, '2025-02-15', NULL),
(20230002, 3, '2025-02-15', NULL),
(20230003, 3, '2025-02-15', NULL),
(20230004, 3, '2025-02-15', NULL),
(20230005, 3, '2025-02-15', NULL),
(20230006, 3, '2025-02-15', NULL),
(20230007, 3, '2025-02-15', NULL),
(20230008, 3, '2025-02-15', NULL),
(20230009, 3, '2025-02-15', NULL),
(20230010, 3, '2025-02-15', NULL),
(20230011, 3, '2025-02-15', NULL),
(20230012, 3, '2025-02-15', NULL),
(20230013, 3, '2025-02-15', NULL),
(20230014, 3, '2025-02-15', NULL),
(20230015, 3, '2025-02-15', NULL),
(20230016, 3, '2025-02-15', NULL),
(20230017, 3, '2025-02-15', NULL),
(20230018, 3, '2025-02-15', NULL),
(20230019, 3, '2025-02-15', NULL),
(20230020, 3, '2025-02-15', NULL),
(20230021, 3, '2025-02-15', NULL),
(20230022, 3, '2025-02-15', NULL),
(20230023, 3, '2025-02-15', NULL),
(20230024, 3, '2025-02-15', NULL),
(20230025, 3, '2025-02-15', NULL),
(20230026, 3, '2025-02-15', NULL),
(20230027, 3, '2025-02-15', NULL),
(20230028, 3, '2025-02-15', NULL),
(20230029, 3, '2025-02-15', NULL),
(20230030, 3, '2025-02-15', NULL),
(20230031, 3, '2025-02-15', NULL),
(20230032, 3, '2025-02-15', NULL),
(20230033, 3, '2025-02-15', NULL),
(20230034, 3, '2025-02-15', NULL),
(20230035, 3, '2025-02-15', NULL),
(20230036, 3, '2025-02-15', NULL),
(20230037, 3, '2025-02-15', NULL),
(20230038, 3, '2025-02-15', NULL),
(20230039, 3, '2025-02-15', NULL),
(20230040, 3, '2025-02-15', NULL),
(20230041, 3, '2025-02-15', NULL),
(20230042, 3, '2025-02-15', NULL),
(20230043, 3, '2025-02-15', NULL),
(20230044, 3, '2025-02-15', NULL),
(20230045, 3, '2025-02-15', NULL),
(20230046, 3, '2025-02-15', NULL),
(20230047, 3, '2025-02-15', NULL),
(20230048, 3, '2025-02-15', NULL),
(20230049, 3, '2025-02-15', NULL),
(20230050, 3, '2025-02-15', NULL),
(20230051, 3, '2025-02-15', NULL),
(20230052, 3, '2025-02-15', NULL),
(20230053, 3, '2025-02-15', NULL),
(20230054, 3, '2025-02-15', NULL),
(20230055, 3, '2025-02-15', NULL);


-- NOTES 
INSERT INTO Note (valeur, num_etudiant, id_examen) VALUES
(13.5, 20230003, 1),
(12.0, 20230004, 1),
(14.0, 20230006, 1),
(11.5, 20230007, 1),
(15.5, 20230009, 1),
(13.0, 20230010, 1),
(12.5, 20230012, 1),
(14.0, 20230013, 1),
(15.0, 20230014, 1),
(16.0, 20230015, 1),
(14.5, 20230016, 1),
(12.0, 20230017, 1),
(13.0, 20230018, 1),
(11.0, 20230019, 1),
(15.0, 20230020, 1),
(16.0, 20230021, 1),
(14.0, 20230022, 1),
(13.0, 20230023, 1),
(15.5, 20230024, 1),
(12.5, 20230025, 1),
(14.5, 20230026, 1),
(13.5, 20230027, 1),
(16.0, 20230028, 1),
(12.5, 20230029, 1),
(13.0, 20230030, 1),
(15.0, 20230031, 1),
(11.5, 20230032, 1),
(14.0, 20230033, 1),
(16.0, 20230034, 1),
(12.0, 20230035, 1),
(13.5, 20230036, 1),
(15.0, 20230037, 1),
(14.0, 20230038, 1),
(12.5, 20230039, 1),
(13.5, 20230040, 1),
(15.0, 20230041, 1),
(16.0, 20230042, 1),
(14.0, 20230043, 1),
(12.5, 20230044, 1),
(13.0, 20230045, 1),
(14.5, 20230046, 1),
(12.0, 20230047, 1),
(15.0, 20230048, 1),
(16.0, 20230049, 1),
(13.0, 20230050, 1),
(14.0, 20230051, 1),
(15.5, 20230052, 1),
(12.5, 20230053, 1),
(13.5, 20230054, 1),
(15.0, 20230055, 1),
(13.0, 20230001, 2),
(12.5, 20230002, 2),
(15.0, 20230005, 2),
(14.0, 20230006, 2),
(13.5, 20230008, 2),
(11.5, 20230009, 2),
(12.0, 20230011, 2),
(15.0, 20230012, 2),
(16.0, 20230013, 2),
(14.5, 20230014, 2),
(13.0, 20230015, 2),
(12.0, 20230016, 2),
(15.5, 20230017, 2),
(14.0, 20230018, 2),
(12.5, 20230019, 2),
(16.0, 20230020, 2),
(13.5, 20230021, 2),
(14.0, 20230022, 2),
(15.0, 20230023, 2),
(12.5, 20230024, 2),
(11.5, 20230025, 2),
(16.0, 20230026, 2),
(14.5, 20230027, 2),
(13.0, 20230028, 2),
(12.5, 20230029, 2),
(14.5, 20230030, 2),
(15.0, 20230031, 2),
(13.0, 20230032, 2),
(14.0, 20230033, 2),
(12.0, 20230034, 2),
(13.5, 20230035, 2),
(15.0, 20230036, 2),
(14.0, 20230037, 2),
(12.5, 20230038, 2),
(13.0, 20230039, 2),
(15.0, 20230040, 2),
(14.0, 20230041, 2),
(16.0, 20230042, 2),
(13.0, 20230043, 2),
(12.0, 20230044, 2),
(14.0, 20230045, 2),
(15.0, 20230046, 2),
(13.0, 20230047, 2),
(12.5, 20230048, 2),
(16.0, 20230049, 2),
(14.0, 20230050, 2),
(15.5, 20230051, 2),
(12.5, 20230052, 2),
(13.0, 20230053, 2),
(14.0, 20230054, 2),
(15.0, 20230055, 2),

(14.0, 20230014, 3),
(12.5, 20230015, 3),
(15.0, 20230016, 3),
(13.5, 20230017, 3),
(16.0, 20230018, 3),
(14.0, 20230019, 3),
(12.0, 20230020, 3),
(15.0, 20230021, 3),
(13.0, 20230022, 3),
(14.5, 20230023, 3),
(12.5, 20230024, 3),
(15.5, 20230025, 3),
(13.0, 20230026, 3),
(14.0, 20230027, 3),
(12.0, 20230028, 3),
(13.5, 20230029, 3),
(15.0, 20230030, 3),
(14.0, 20230031, 3),
(12.5, 20230032, 3),
(13.5, 20230033, 3),
(15.0, 20230034, 3),
(14.0, 20230035, 3),
(12.0, 20230036, 3),
(15.0, 20230037, 3),
(14.0, 20230038, 3),
(16.0, 20230039, 3),
(13.5, 20230040, 3),
(12.5, 20230041, 3),
(15.0, 20230042, 3),
(14.0, 20230043, 3),
(12.0, 20230044, 3),
(13.5, 20230045, 3),
(15.0, 20230046, 3),
(14.0, 20230047, 3),
(12.5, 20230048, 3),
(15.0, 20230049, 3),
(14.5, 20230050, 3),
(12.0, 20230051, 3),
(13.0, 20230052, 3),
(14.0, 20230053, 3),
(15.0, 20230054, 3),
(16.0, 20230055, 3),

---------------------

(14.0, 20230001, 4),
(12.5, 20230002, 4),
(15.0, 20230003, 4),
(13.5, 20230004, 4),
(16.0, 20230005, 4),
(14.0, 20230006, 4),
(12.0, 20230007, 4),
(15.5, 20230008, 4),
(13.0, 20230009, 4),
(14.0, 20230010, 4),
(12.5, 20230011, 4),
(13.5, 20230012, 4),
(15.0, 20230013, 4),
(14.0, 20230014, 4),
(12.5, 20230015, 4),
(13.0, 20230016, 4),
(15.0, 20230017, 4),
(14.0, 20230018, 4),
(12.0, 20230019, 4),
(13.5, 20230020, 4),
(15.0, 20230021, 4),
(14.5, 20230022, 4),
(12.5, 20230023, 4),
(13.0, 20230024, 4),
(16.0, 20230025, 4),
(14.0, 20230026, 4),
(13.5, 20230027, 4),
(12.0, 20230028, 4),
(15.0, 20230029, 4),
(14.0, 20230030, 4),
(13.0, 20230031, 4),
(12.5, 20230032, 4),
(15.0, 20230033, 4),
(14.5, 20230034, 4),
(12.0, 20230035, 4),
(15.5, 20230036, 4),
(13.0, 20230037, 4),
(14.0, 20230038, 4),
(12.5, 20230039, 4),
(15.0, 20230040, 4),
(14.0, 20230041, 4),
(13.0, 20230042, 4),
(16.0, 20230043, 4),
(12.0, 20230044, 4),
(13.5, 20230045, 4),
(15.0, 20230046, 4),
(14.0, 20230047, 4),
(12.5, 20230048, 4),
(13.5, 20230049, 4),
(15.0, 20230050, 4),
(14.0, 20230051, 4),
(12.5, 20230052, 4),
(13.0, 20230053, 4),
(14.0, 20230054, 4),
(15.0, 20230055, 4);

-- PORTE
INSERT INTO Porte (id_examen, id_salle) VALUES
(1,1),
(2,2),
(3,3);

-- A_LIEU_DANS
INSERT INTO A_Lieu_Dans (id_cours, id_salle) VALUES
(1,3),
(2,2),
(3,1);

-- ENCADRE
-- ENCADRE (chaque examen est encadré par 1 professeur)
INSERT INTO Encadre (id_examen, id_enseignant) VALUES
(1,1),
(2,2),
(3,1),
(4,3),
(5,4),
(6,2),
(7,5),
(8,3),
(9,4);


INSERT INTO Enseigne (id_cours, id_enseignant) VALUES
(1,1),
(1,4),
(2,2),
(2,5),
(3,3),
(3,1);


-------------

-- Afficher les  ́etudiants qui n’ont pas encore passé d’examens.
SELECT *
FROM Etudiant
WHERE num_etudiant NOT IN (
    SELECT DISTINCT num_etudiant
    FROM Note
);

-- Calculer le nombre total d’ ́etudiants inscrits `a la plateforme.
SELECT COUNT(*) AS total_etudiants
FROM Etudiant;

-- Trouver les  ́etudiants ayant am ́elior ́e leurs notes entre deux semestres cons ́ecutifs.
WITH Moyennes AS (
    SELECT 
        n.num_etudiant,
        c.periode AS semestre,
        AVG(n.valeur) AS moyenne
    FROM Note n
    JOIN Examen e ON n.id_examen = e.id_examen
    JOIN Cours c ON e.id_cours = c.id_cours
    GROUP BY n.num_etudiant, c.periode
)
SELECT 
    e.num_etudiant,
    e.nom,
    e.prenom,
    s1.moyenne AS moyenne_semestre1,
    s2.moyenne AS moyenne_semestre2
FROM Moyennes s1
JOIN Moyennes s2
    ON s1.num_etudiant = s2.num_etudiant
    AND s1.semestre = 'S1'
    AND s2.semestre = 'S2'
JOIN Etudiant e ON e.num_etudiant = s1.num_etudiant
WHERE s2.moyenne > s1.moyenne;

-- Obtenir la moyenne des notes pour chaque cours.
SELECT
    c.libelle AS cours,
    ROUND(AVG(n.valeur), 2) AS moyenne_cours
FROM Note n
JOIN Examen e ON n.id_examen = e.id_examen
JOIN Cours c ON e.id_cours = c.id_cours
GROUP BY c.libelle
ORDER BY moyenne_cours DESC;



-- Afficher les détails des enseignants qui encadrent des examens (avec nom de l’examen).
SELECT
    en.nom AS nom_enseignant, en.prenom AS prenom_enseignant,
    e.id_examen,
    c.libelle AS cours,
    e.type_examen
FROM Encadre ec
JOIN Enseignant en ON ec.id_enseignant = en.id_enseignant
JOIN Examen e ON ec.id_examen = e.id_examen
JOIN Cours c ON e.id_cours = c.id_cours
ORDER BY en.nom, e.date_examen;
 

 -- Afficher le nombre total d’examens organis ́es pour chaque cours.
 SELECT c.libelle AS cours,
    COUNT(e.id_examen) AS total_examens
FROM Cours c
LEFT JOIN Examen e ON c.id_cours = e.id_cours
GROUP BY c.libelle
ORDER BY total_examens DESC;

-- Obtenir la répartition des étudiants par tranche d’âge (moins de 20 ans, 20-30 ans, plus de 30 ans).
SELECT CASE 
    WHEN (strftime('%Y', 'now') - strftime('%Y', date_naissance)) < 20 THEN 'Moins de 20 ans'
    WHEN (strftime('%Y', 'now') - strftime('%Y', date_naissance)) BETWEEN 20 AND 30 THEN '20-30 ans'
    ELSE 'Plus de 30 ans'
END AS tranche_age,
COUNT(*) AS nombre_etudiants
FROM Etudiant
GROUP BY tranche_age;

-- AAfficher les étudiants ayant une moyenne générale supérieure à 15/20.
SELECT
    e.num_etudiant,
    e.nom,
    e.prenom,
    ROUND(AVG(n.valeur), 2) AS moyenne_generale
FROM Etudiant e
JOIN Note n ON e.num_etudiant = n.num_etudiant
GROUP BY e.num_etudiant, e.nom, e.prenom
HAVING AVG(n.valeur) > 15
ORDER BY moyenne_generale DESC;

-- Trouver les enseignants qui ne dispensent aucun cours.
SELECT 
    e.id_enseignant,
    e.nom,
    e.prenom,
    e.email
fROM Enseignant e
lEFT JOIN Cours c ON e.id_enseignant = c.id_enseignant
wHERE c.id_cours IS NULL; 

-- Lister les cours dispens ́es par un enseignant donn ́e (nom de l’enseignant).
SELECT 
    c.id_cours,
    c.libelle AS nom_cours,
    c.credits,
    c.periode
fROM Cours c
jOIN Enseignant e ON c.id_enseignant = e.id_enseignant
wHERE e.nom = 'Lemoine'; -- exemple

-- Obtenir le nombre total d’inscriptions par cours et trier par ordre d ́ecroissant.
SELECT 
    c.id_cours,
    c.libelle AS nom_cours,
    COUNT(i.id_inscription) AS total_inscriptions
fROM Cours c
lEFT JOIN Inscription i ON c.id_cours = i.id_cours
gROUP BY c.id_cours, c.libelle
oRDER BY total_inscriptions DESC;
 

 -- Afficher les étudiants qui ont obtenu la meilleure note pour chaque examen.
 SELECT e.num_etudiant, e.nom, e.prenom, n.id_examen, n.valeur AS meilleure_note
FROM Note n
JOIN Etudiant e ON e.num_etudiant = n.num_etudiant
WHERE n.valeur = (
    SELECT MAX(n2.valeur)
    FROM Note n2
    WHERE n2.id_examen = n.id_examen
)
ORDER BY n.id_examen;

-- Lister les inscriptions réalisées après une date donnée.
SELECT 
    i.id_inscription,
    i.num_etudiant,
    e.nom,
    e.prenom,
    i.id_cours,
    c.libelle AS nom_cours,
    i.date_inscription
fROM Inscription i
jOIN Etudiant e ON i.num_etudiant = e.num_etudiant
jOIN Cours c ON i.id_cours = c.id_cours
wHERE i.date_inscription > '2025-01-01'
oRDER BY i.date_inscription;

-- Obtenir le nombre moyen d’inscriptions par étudiant.
SELECT ROUND(AVG(COUNT(*)) OVER (), 2) AS moyenne_inscriptions_par_etudiant
FROM Inscription
GROUP BY num_etudiant;

-- Trouver les inscriptions faites par un  ́etudiant donn ́e (nom et pr ́enom).
SELECT 
    i.id_inscription,
    i.date_inscription,
    c.id_cours,
    c.libelle AS nom_cours
FROM Inscription i
JOIN Etudiant e ON i.num_etudiant = e.num_etudiant
JOIN Cours c ON i.id_cours = c.id_cours
WHERE e.nom = 'Dupont' 
  AND e.prenom = 'Marie'
ORDER BY i.date_inscription;

-- Afficher les étudiants inscrits à un cours spécifique (nom du cours donné).
SELECT 
    e.num_etudiant,
    e.nom,
    e.prenom,
    e.email,
    i.date_inscription
FROM Inscription i
JOIN Etudiant e ON i.num_etudiant = e.num_etudiant
JOIN Cours c ON i.id_cours = c.id_cours
WHERE c.libelle = 'Bases de données'
ORDER BY e.nom, e.prenom;



-- Lister l’évolution du nombre d’inscriptions par mois pour une année donnée.
-- Remplacer '2025' par l'année souhaitée
SELECT 
    STRFTIME('%m', date_inscription) AS mois,
    COUNT(*) AS nombre_inscriptions
FROM Inscription
WHERE STRFTIME('%Y', date_inscription) = '2025'
GROUP BY mois
ORDER BY mois;

-- Obtenir la liste des étudiants avec leur moyenne générale pour chaque cours auquel ils sont inscrits.:
SELECT 
    e.num_etudiant,
    e.nom,
    e.prenom,
    c.id_cours,
    c.libelle AS nom_cours,
    ROUND(AVG(n.valeur), 2) AS moyenne_cours
FROM Note n
JOIN Examen ex ON n.id_examen = ex.id_examen
JOIN Cours c ON ex.id_cours = c.id_cours
JOIN Etudiant e ON n.num_etudiant = e.num_etudiant
GROUP BY e.num_etudiant, c.id_cours, c.libelle
ORDER BY e.nom, e.prenom, c.libelle;


-- Afficher les étudiants qui sont inscrits à plus de 3 cours.
SELECT 
    e.num_etudiant,
    e.nom,
    e.prenom,
    COUNT(i.id_cours) AS nombre_cours
FROM Inscription i
JOIN Etudiant e ON i.num_etudiant = e.num_etudiant
GROUP BY e.num_etudiant, e.nom, e.prenom
HAVING COUNT(i.id_cours) > 3
ORDER BY nombre_cours DESC;

-- Obtenir la liste des enseignants et les cours qu’ils dispensent.
SELECT 
    En.nom AS enseignant_nom,
    En.prenom AS enseignant_prenom,
    C.libelle AS cours
FROM 
    Enseignant En
LEFT JOIN 
    Cours C ON En.id_enseignant = C.id_enseignant
ORDER BY 
    En.nom, En.prenom, C.libelle;



-- Afficher la liste de tous les étudiants avec leur nom, prénom, date de naissance et email.
SELECT 
    nom,
    prenom,
    date_naissance,
    email
FROM 
    Etudiant
ORDER BY 
    nom, prenom;

-- Obtenir la liste des cours et le nombre total d’inscriptions pour chaque cours.
SELECT 
    C.libelle AS cours,
    COUNT(I.num_etudiant) AS nb_inscriptions
FROM 
    Cours C
LEFT JOIN 
    Inscription I ON C.id_cours = I.id_cours
GROUP BY 
    C.id_cours, C.libelle
ORDER BY 
    nb_inscriptions DESC;


-- Lister les cours qui ont plus de 50 étudiants inscrits.
SELECT 
    C.libelle AS cours,
    COUNT(I.num_etudiant) AS nb_etudiants
FROM 
    Cours C
jOIN 
    Inscription I ON C.id_cours = I.id_cours
GROUP BY 
    C.id_cours, C.libelle
HAVING 
    COUNT(I.num_etudiant) > 50
ORDER BY 
    nb_etudiants DESC;


-- Afficher les cours ayant le taux de réussite le plus élevé (nombre d’étudiants ayant une note 10/20).

WITH TauxReussite AS (
    SELECT 
        C.id_cours,
        C.libelle AS cours,
        1.0 * SUM(CASE WHEN N.valeur >= 10 THEN 1 ELSE 0 END) / cOUNT(N.id_note) AS taux_reussite
    FROM 
        Cours C
    JOIN 
        Examen Ex ON C.id_cours = Ex.id_cours
    JOIN 
        Note N ON Ex.id_examen = N.id_examen
    GROUP BY 
        C.id_cours, C.libelle
)
SELECT 
    cours,
    ROUND(taux_reussite * 100, 2) AS taux_reussite_pourcent
fROM 
    TauxReussite
wHERE 
    taux_reussite = (SELECT MAX(taux_reussite) FROM TauxReussite);

    
-- Afficher le nombre d’inscriptions annulées par mois
SELECT 
    STRFTIME('%Y-%m', date_annulation) AS mois,
    COUNT(*) AS nb_annulations
FROM 
    Inscription
WHERE 
    date_annulation IS NOT NULL
GROUP BY 
    mois
ORDER BY 
    mois;


-- Trouver les étudiants inscrits à tous les cours dispensés par un enseignant donné
SELECT 
    E.num_etudiant,
    E.nom,
    E.prenom
FROM 
    Etudiant E
JOIN 
    Inscription I ON E.num_etudiant = I.num_etudiant
JOIN 
    Cours C ON I.id_cours = C.id_cours
JOIN 
    Enseignant En ON C.id_enseignant = En.id_enseignant
WHERE 
    En.nom = 'Rahmani' AND En.prenom = 'Khaled'
GROUP BY 
    E.num_etudiant, E.nom, E.prenom
HAVING 
    COUNT(DISTINCT C.id_cours) = (
        SELECT COUNT(*) 
        FROM Cours 
        WHERE id_enseignant = En.id_enseignant );




--  Lister les étudiants, leurs cours et leurs enseignants pour chaque inscription

SELECT 
    Etu.nom AS etudiant_nom,
    Etu.prenom AS etudiant_prenom,
    C.libelle AS cours,
    En.nom AS enseignant_nom,
    En.prenom AS enseignant_prenom
FROM 
    Inscription I
JOIN 
    Etudiant Etu ON I.num_etudiant = Etu.num_etudiant
JOIN 
    Cours C ON I.id_cours = C.id_cours
LEFT JOIN 
    Enseignant En ON C.id_enseignant = En.id_enseignant
ORDER BY 
    Etu.nom, Etu.prenom, C.libelle;


 --  Obtenir la liste des cours où la moyenne des notes est inférieure à 12/20

SELECT 
    Etu.nom AS etudiant_nom,
    Etu.prenom AS etudiant_prenom,
    C.libelle AS cours,
    En.nom AS enseignant_nom,
    En.prenom AS enseignant_prenom
FROM 
    Inscription I
JOIN 
    Etudiant Etu ON I.num_etudiant = Etu.num_etudiant
JOIN 
    Cours C ON I.id_cours = C.id_cours
LEFT JOIN 
    Enseignant En ON C.id_enseignant = En.id_enseignant
ORDER BY 
    Etu.nom, Etu.prenom, C.libelle;



--  Afficher la date d’inscription de chaque étudiant pour chaque cours

SELECT 
    Etu.num_etudiant,
    Etu.nom,
    Etu.prenom,
    C.id_cours,
    C.libelle AS cours,
    I.date_inscription
FROM 
    Inscription I
JOIN 
    Etudiant Etu ON I.num_etudiant = Etu.num_etudiant
JOIN 
    Cours C ON I.id_cours = C.id_cours
ORDER BY 
    Etu.nom, Etu.prenom, C.libelle;


--  Trouver les étudiants qui ont passé un examen spécifique (nom de l’examen)

SELECT 
    Etu.num_etudiant,
    Etu.nom,
    Etu.prenom,
    N.valeur AS note,
    Ex.date_examen,
    Ex.type_examen,
    Ex.semestre
FROM 
    Note N
JOIN 
    Etudiant Etu ON N.num_etudiant = Etu.num_etudiant
JOIN 
    Examen Ex ON N.id_examen = Ex.id_examen
WHERE 
    Ex.type_examen = 'TP'
ORDER BY 
    Etu.nom, Etu.prenom;


--   Afficher les notes obtenues par les étudiants pour un cours donné

SELECT 
    Etu.num_etudiant,
    Etu.nom,
    Etu.prenom,
    Ex.id_examen,
    Ex.type_examen,
    Ex.semestre,
    N.valeur AS note
FROM 
    Note N
JOIN 
    Etudiant Etu ON N.num_etudiant = Etu.num_etudiant
JOIN 
    Examen Ex ON N.id_examen = Ex.id_examen
WHERE 
    Ex.id_cours = 1
ORDER BY 
    Etu.nom, Etu.prenom, Ex.date_examen


--  Lister tous les examens programmés pour un cours donné

SELECT 
    id_examen,
    date_examen,
    type_examen,
    semestre
FROM 
    Examen
WHERE 
    id_cours = 3
ORDER BY 
    date_examen;


--  Obtenir la liste de tous les cours disponibles et leur enseignant responsable

SELECT 
    C.id_cours,
    C.libelle AS cours,
    C.credits,
    C.periode,
    En.nom AS enseignant_nom,
    En.prenom AS enseignant_prenom
FROM 
    Cours C
LEFT JOIN 
    Enseignant En ON C.id_enseignant = En.id_enseignant
ORDER BY 
    C.libelle;


--  Obtenir la liste de tous les cours disponibles et leur enseignant responsable

SELECT 
    En.nom,
    En.prenom,
    COUNT(DISTINCT I.num_etudiant) AS nb_etudiants
FROM 
    Enseignant En
JOIN 
    Cours C ON En.id_enseignant = C.id_enseignant
LEFT JOIN 
    Inscription I ON C.id_cours = I.id_cours
GROUP BY 
    En.id_enseignant, En.nom, En.prenom
ORDER BY 
    nb_etudiants DESC;

--  Afficher les cours qui n’ont aucune inscription

SELECT 
    C.id_cours,
    C.libelle,
    C.credits,
    C.periode
FROM 
    Cours C
LEFT JOIN 
    Inscription I ON C.id_cours = I.id_cours
WHERE 
    I.id_inscription IS NULL;


--  Afficher les statistiques de performance des étudiants par enseignant (moyenne des notes par enseignant)

SELECT
    En.nom,
    En.prenom,
    AVG(N.valeur) AS moyenne_notes
FROM
    Note N
JOIN
    Examen Ex ON N.id_examen = Ex.id_examen
JOIN
    Cours C ON Ex.id_cours = C.id_cours
JOIN
    Enseignant En ON C.id_enseignant = En.id_enseignant
GROUP BY
    En.id_enseignant, En.nom, En.prenom
ORDER BY
    moyenne_notes DESC;


--  Afficher le nombre total de cours dispensés par chaque enseignant


SELECT 
    E.nom,
    E.prenom,
    COUNT(C.id_cours) AS nb_cours
FROM 
    Enseignant E
LEFT JOIN 
    Cours C ON E.id_enseignant = C.id_enseignant
GROUP BY 
    E.id_enseignant, E.nom, E.prenom;


--  Afficher les cours dispensés par un enseignant donné

SELECT 
    C.id_cours,
    C.libelle,
    C.credits,
    C.periode
fROM 
    Cours C
jOIN 
    Enseignant E ON C.id_enseignant = E.id_enseignant
wHERE 
    E.nom = 'Lemoine' 
    AND E.prenom = 'Paul';



-
-
-
-
-
-
-
-
-
-
-
-
-
-

-
-
-
-
-
-
-
-
-
