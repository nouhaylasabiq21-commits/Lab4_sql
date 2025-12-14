USE bibliotheque;

INSERT INTO auteur (nom)
VALUES 
  ('Victor Hugo'),
  ('George Orwell'),
  ('Jane Austen');

SELECT * FROM auteur;
SELECT id, nom FROM auteur;
INSERT INTO ouvrage (titre, disponible, auteur_id)
VALUES 
  ('Les Misérables', TRUE, 1),
  ('1984', FALSE, 2),
  ('Pride and Prejudice', TRUE, 3);
SELECT * FROM ouvrage;
INSERT INTO abonne (nom, email)
VALUES 
  ('Karim', 'karim@mail.com'),
  ('Lucie', 'lucie@mail.com');

SELECT * FROM abonne;
SELECT id, titre FROM ouvrage;
SELECT id, nom FROM abonne;
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut)
VALUES (1, 2, '2025-06-18');

SELECT * FROM emprunt;
UPDATE ouvrage
SET disponible = FALSE
WHERE titre = 'Les Misérables';

SELECT * FROM ouvrage WHERE titre = 'Les Misérables';
UPDATE abonne
SET email = 'karim.new@mail.com'
WHERE nom = 'Karim';

SELECT * FROM abonne WHERE nom = 'Karim';
SELECT * FROM emprunt;
UPDATE emprunt
SET date_fin = CURDATE()
WHERE ouvrage_id = 1;
SELECT * FROM emprunt WHERE ouvrage_id = 1;
DELETE FROM auteur
WHERE nom = 'George Orwell';

SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT id, titre FROM ouvrage;
SELECT id, nom FROM abonne;
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut)
VALUES (1, 4 , CURDATE());
DELETE FROM ouvrage
WHERE id = 1;
DELETE FROM abonne
WHERE nom = 'Lucie';

SELECT * FROM abonne;
SELECT * FROM emprunt;
START TRANSACTION;

INSERT INTO abonne (nom, email)
VALUES ('Samir', 'samir@mail.com');

INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut)
VALUES (1, LAST_INSERT_ID(), '2025-06-19');

COMMIT;

SELECT * FROM abonne WHERE nom='Samir';
SELECT * FROM emprunt;
START TRANSACTION;

INSERT INTO abonne (nom, email)
VALUES ('TestRollback', 'test@rollback.com');

ROLLBACK;

SELECT * FROM abonne WHERE nom='TestRollback';







