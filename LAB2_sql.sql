USE bibliotheque;
CREATE TABLE auteur (
  id   INT AUTO_INCREMENT PRIMARY KEY,
  nom  VARCHAR(100) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE ouvrage (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  titre       VARCHAR(200) NOT NULL,
  disponible  BOOLEAN NOT NULL DEFAULT TRUE,
  auteur_id   INT NOT NULL,
  CONSTRAINT fk_ouvrage_auteur
    FOREIGN KEY (auteur_id)
    REFERENCES auteur(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;
CREATE TABLE abonne (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  nom   VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE emprunt (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  ouvrage_id  INT NOT NULL,
  abonne_id   INT NOT NULL,
  date_debut  DATE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  date_fin    DATE,
  CONSTRAINT fk_emprunt_ouvrage
    FOREIGN KEY (ouvrage_id)
    REFERENCES ouvrage(id)
    ON DELETE RESTRICT,
  CONSTRAINT fk_emprunt_abonne
    FOREIGN KEY (abonne_id)
    REFERENCES abonne(id)
    ON DELETE CASCADE,
  CONSTRAINT ck_date_emprunt
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
) ENGINE=InnoDB;
ALTER TABLE ouvrage ADD INDEX (disponible);
ALTER TABLE emprunt ADD INDEX (date_fin);
/**
 * --------------------------------------------------------------------------------
 * RAPPORT GENERAL SUR LES CONTRAINTES EN BASE DE DONNÉES
 * --------------------------------------------------------------------------------
 * * L'utilisation de contraintes est ESSENTIELLE pour garantir l'intégrité, la 
 * cohérence et la fiabilité des données stockées, ce qui est crucial pour 
 * prévenir les anomalies (erreurs) et maintenir la qualité globale des informations.
 * * 1. PRIMARY KEY (Clé Primaire) 
 * - Rôle : Assurer l'identification unique et l'intégrité de l'entité.
 * - Intérêt : Empêche les anomalies de DOUBLON et de VALEUR NULLE pour 
 * l'identifiant principal. Elle est la base de toute référence externe.
 * * 2. FOREIGN KEY (Clé Étrangère) 
 * - Rôle : Maintenir l'intégrité référentielle entre les tables.
 * - Intérêt : Empêche les ANOMALIES DE RÉFÉRENCE PENDANTE. Garantit que toute 
 * valeur dans cette colonne existe bel et bien dans la table parente (référencée).
 * Les actions ON DELETE/ON UPDATE gèrent la propagation des modifications 
 * pour maintenir la cohérence inter-tables.
 * * 3. NOT NULL (Non Nulle) 
 * - Rôle : S'assurer qu'une colonne contienne toujours une valeur.
 * - Intérêt : Évite les ANOMALIES DE VALEUR MANQUANTE pour les données jugées 
 * essentielles. Force le système ou l'utilisateur à fournir une information.
 * * 4. UNIQUE (Unique) 
 * - Rôle : S'assurer que toutes les valeurs d'une colonne (ou d'un groupe 
 * de colonnes) sont uniques.
 * - Intérêt : Empêche les doublons pour des attributs qui ne sont pas la 
 * clé primaire (ex: numéro de sécurité sociale, adresse email, nom d'utilisateur). 
 * Prévient les ANOMALIES DE REDONDANCE de données importantes.
 * * 5. CHECK (Vérification) 
 * - Rôle : Appliquer une condition ou règle de validation spécifique.
 * - Intérêt : Évite les ANOMALIES LOGIQUES. Par exemple, garantir qu'un âge 
 * soit positif (age > 0) ou qu'une date de fin soit postérieure à une date 
 * de début.
 * * 6. DEFAULT (Valeur par Défaut) 
 * - Rôle : Fournir une valeur automatique si aucune n'est explicitement fournie.
 * - Intérêt : Empêche les ANOMALIES DE VALEUR NULLE et réduit la charge de 
 * travail des applications lors de l'insertion de données.
 * --------------------------------------------------------------------------------
 **/