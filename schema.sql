CREATE DATABASE IF NOT EXISTS uncp_acm_postproject CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE uncp_acm_postproject;
CREATE TABLE IF NOT EXISTS members (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(254) NOT NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 major VARCHAR(100) NOT NULL,
 year_of_study VARCHAR(20) NOT NULL,
 bio TEXT NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS events (
 id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(150) NOT NULL,
 category VARCHAR(40) NOT NULL,
 description TEXT NOT NULL,
 schedule_label VARCHAR(100) NOT NULL,
 venue VARCHAR(100) NOT NULL,
 is_demo BOOLEAN NOT NULL DEFAULT TRUE,
 slug VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS rsvps (
 member_id INT UNSIGNED NOT NULL,
 event_id INT UNSIGNED NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 PRIMARY KEY(member_id,event_id),
 FOREIGN KEY(member_id) REFERENCES members(id) ON DELETE CASCADE,
 FOREIGN KEY(event_id) REFERENCES events(id) ON DELETE CASCADE
) ENGINE=InnoDB;
INSERT IGNORE INTO events(title,category,description,schedule_label,venue,slug) VALUES
('Build night','Workshop','Bring a small project and practice turning an idea into something you can run. This sample event demonstrates the sign-up workflow.','Sample event · date to be announced','Sample venue · campus lab','build-night'),
('Programming practice circle','Peer learning','Work through programming exercises and compare approaches with other members. This is demonstration content.','Sample event · date to be announced','Sample venue · campus lab','practice-circle'),
('Careers in computing','Discussion','Explore questions about portfolios, internships and learning beyond the classroom. This is a sample event, not an announced chapter activity.','Sample event · date to be announced','Sample venue · online','careers');

