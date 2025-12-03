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




-- tables manupilation

