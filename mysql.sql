-- tables creation

CREATE TABLE roles(
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50)
) ENGINE=INNODB;

CREATE TABLE bdemembers(
  id INT PRIMARY KEY AUTO_INCREMENT,
  firstname VARCHAR(50),
  lastname VARCHAR(50),
  email VARCHAR(50),
  dateadhesion DATE DEFAULT (CURRENT_DATE),
  roleid Int,
  FOREIGN KEY (roleid) REFERENCES roles(id)
) ENGINE=INNODB;

CREATE TABLE events(
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50),
  description TEXT,
  email VARCHAR(50),
  date DATE,
  place VARCHAR(50),
  budget DECIMAL
) ENGINE=INNODB;

CREATE TABLE participants(
  id INT PRIMARY KEY AUTO_INCREMENT,
  firstname VARCHAR(50),
  lastname VARCHAR(50),
  email VARCHAR(50),
  date TIMESTAMP DEFAULT (CURRENT_TIMESTAMP),
  status VARCHAR(50)
) ENGINE=INNODB;

CREATE TABLE activities(
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50),
  description TEXT
) ENGINE=INNODB;

ALTER TABLE events
ADD(
    activityid INT,
    FOREIGN KEY (activityid) REFERENCES activities(id)
    )
    
CREATE TABLE eventparticipants(
  id INT PRIMARY KEY AUTO_INCREMENT,
  eventid INT,
  participantid INT,
  FOREIGN KEY (eventid) REFERENCES events(id),
  FOREIGN KEY (participantid) REFERENCES participants(id)
) ENGINE=INNODB;

--adding forgoten date 
ALTER TABLE eventparticipants
ADD createdat TIMESTAMP DEFAULT (CURRENT_TIMESTAMP)


-- creating an associative table to save the event organizers bde 
CREATE TABLE eventbdemembers(
  id INT PRIMARY KEY AUTO_INCREMENT,
  bdememberid INT,
  eventid INT,
  createdat TIMESTAMP DEFAULT (CURRENT_TIMESTAMP),
  FOREIGN KEY (eventid) REFERENCES events(id),
  FOREIGN KEY (bdememberid) REFERENCES bdemembers(id)
) ENGINE=INNODB;




-- tables manipulation

--  activities
INSERT INTO activities (name,description)
VALUES ("hackathon", "A hackathon is a fast-paced, collaborative event where individuals or teams come together to design, build, and present creative solutions to real-world challenges—usually within 24 to 48 hours."),
("soirées de networking", "Une soirée de networking est un événement convivial où professionnels et étudiants se rencontrent pour échanger, créer des contacts et explorer des opportunités."),
("ateliers techniques", "sessions pratiques où les participants approfondissent des compétences spécialisées grâce à des démonstrations, exercices et outils concrets."),
("compétitions sportives", "événements dynamiques où des équipes ou individus s’affrontent pour démontrer leurs performances physiques et leur esprit sportif.")


-- events
/*ALTER TABLE events 
DROP email;*/
INSERT INTO events (name, description, place, budget, activityid) VALUES
('Hackathon InnovTech', 'Un marathon d’innovation où les équipes développent des solutions technologiques en 48 heures.', 'Campus Hall A', 3000, 1),
('Soirée de Networking Pro', 'Un événement convivial permettant aux participants d’échanger et d’étendre leur réseau professionnel.', 'Salle Prestige', 1200, 2),
('Atelier Technique IA', 'Session pratique dédiée à l’apprentissage d’outils et techniques en intelligence artificielle.', 'Laboratoire Informatique', 800, 3),
('Tournoi Sportif Interclubs', 'Compétition sportive regroupant plusieurs équipes pour promouvoir le fair-play et l’esprit d’équipe.', 'Stade Universitaire', 2500, 4);

-- roles

INSERT INTO roles(name)
VALUES ("président"),
("trésorier"),
("secrétaire "),
("membre actif")


-- bdemembers 
INSERT INTO bdemembers (firstname, lastname, email, roleid) VALUES
('Alice', 'Martin', 'alice.martin@example.com', 1),
('Bob', 'Durand', 'bob.durand@example.com', 2),
('Claire', 'Lefevre', 'claire.lefevre@example.com', 3),
('David', 'Moreau', 'david.moreau@example.com', 4),
('Emma', 'Dubois', 'emma.dubois@example.com', 1),
('François', 'Petit', 'francois.petit@example.com', 2),
('Gabrielle', 'Roux', 'gabrielle.roux@example.com', 3),
('Hugo', 'Garnier', 'hugo.garnier@example.com', 4);

-- events participants 
INSERT INTO eventparticipants (eventid, participantid) VALUES
(9, 1),
(9, 2),
(9, 3),
(10, 4),
(10, 5),
(10, 6),
(11, 7),
(11, 8),
(11, 1),
(12, 2),
(12, 3),
(12, 4);

-- bdemembers event organizers
INSERT INTO eventbdemembers (eventid, bdememberid) VALUES
(9, 1),
(9, 2),
(9, 3),
(9, 4),
(10, 5),
(10, 6),
(10, 7),
(10, 8),
(11, 1),
(11, 2),
(11, 3),
(11, 4),
(12, 5),
(12, 6),
(12, 7),
(12, 8);
