"# Lab4_sql" 
#  Lab 4 – CRUD & Transactions (MySQL)

##  Objectif
Ce laboratoire a pour objectif d’apprendre à manipuler les données d’une base MySQL en utilisant les opérations **INSERT**, **UPDATE** et **DELETE**, tout en respectant l’intégrité référentielle et en découvrant la gestion des **transactions**.

---

##  Environnement de travail
- MySQL Workbench
- Base de données : `bibliotheque`
- Tables :
  - `auteur`
  - `ouvrage`
  - `abonne`
  - `emprunt`

---

##  Étape 1 – Connexion à la base

---

##  Étape 2 – INSERT : Création des données

### 2.1 Ajout des auteurs
Insertion de plusieurs auteurs dans la table `auteur`.

![ ](screenshots/image1.png)


---

### 2.2 Ajout des ouvrages
Insertion des ouvrages avec référence aux auteurs via une clé étrangère.

![ ](screenshots/image2.png)


---

### 2.3 Ajout des abonnés
Insertion de nouveaux abonnés dans la table `abonne`.

![ ](screenshots/image3.png)

 
 
---

### 2.4 Enregistrement d’un emprunt
Création d’un emprunt associant un ouvrage à un abonné.

![ ](screenshots/image4.png)



---

##  Étape 3 – UPDATE : Modification des données

### 3.1 Mise à jour de la disponibilité d’un ouvrage
Modification du champ `disponible` pour un ouvrage donné.

![ ](screenshots/image5.png)


---

### 3.2 Mise à jour de l’email d’un abonné
Modification de l’adresse email d’un abonné.

![ ](screenshots/image6.png)



---

### 3.3 Clôture d’un emprunt
Ajout d’une date de fin à un emprunt existant.

![ ](screenshots/image7.png)


---

##  Étape 4 – DELETE : Suppression et contraintes

### 4.1 Suppression d’un auteur (CASCADE)
Suppression d’un auteur entraînant la suppression automatique de ses ouvrages.

![ ](screenshots/image8.png)

![ ](screenshots/image9.png)
---

### 4.2 Suppression bloquée par contrainte (RESTRICT)
Tentative de suppression d’un ouvrage encore emprunté, bloquée par une contrainte d’intégrité.

![ ](screenshots/image10.png)


---

### 4.3 Suppression d’un abonné (CASCADE)
Suppression d’un abonné entraînant la suppression de ses emprunts.

![ ](screenshots/image11.png)


---

##  Étape 5 – Transactions

### 5.1 Transaction validée (COMMIT)
Exécution de plusieurs opérations regroupées dans une transaction validée avec `COMMIT`.

![ ](screenshots/image12.png)
![ ](screenshots/image13.png)


---

## Livrables
- `lab4.sql` : script SQL contenant toutes les commandes INSERT, UPDATE, DELETE et un exemple de transaction
- `README.md` : documentation du laboratoire
- Dossier `screenshots/` contenant les 13 captures d’écran

---

##  Conclusion
Ce laboratoire permet de maîtriser les opérations CRUD en MySQL, de comprendre le fonctionnement des clés étrangères, des contraintes d’intégrité référentielle ainsi que l’importance des transactions pour garantir la cohérence des données.






