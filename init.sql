CREATE DATABASE IF NOT EXISTS sitesafe;
USE sitesafe;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(50) NOT NULL,
    role ENUM('Admin','Manager','Supervisor','Worker') DEFAULT 'Worker',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS incidents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    severity ENUM('Low','Medium','High','Critical') DEFAULT 'Low',
    description TEXT,
    reported_by VARCHAR(50),
    status ENUM('Open','Closed') DEFAULT 'Open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, password, role) VALUES
('admin', 'admin123', 'Admin'),
('manager1', 'manager123', 'Manager'),
('supervisor1', 'super123', 'Supervisor'),
('worker1', 'worker123', 'Worker');

INSERT INTO incidents (title, location, severity, description, reported_by, status) VALUES
('Worker slipped on wet floor', 'Site A - Block 3', 'High', 'Worker slipped near water leakage area', 'worker1', 'Open'),
('Helmet not worn', 'Site B - Entry Gate', 'Medium', 'Worker found without helmet at entry', 'supervisor1', 'Closed'),
('Exposed electrical wire', 'Site A - Floor 2', 'Critical', 'Electrical wire exposed near construction area', 'worker1', 'Open');
