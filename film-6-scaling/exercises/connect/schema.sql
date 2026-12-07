CREATE TABLE users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    username VARCHAR(80) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE schools (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    type ENUM('Primary', 'Secondary', 'Higher Education') NOT NULL,
    location VARCHAR(150) NOT NULL,
    founded_year SMALLINT UNSIGNED NOT NULL CHECK (founded_year > 0),
    UNIQUE (name, location)
) ENGINE = InnoDB;

CREATE TABLE companies (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    industry ENUM('Technology', 'Education', 'Business') NOT NULL,
    location VARCHAR(150) NOT NULL,
    UNIQUE (name, location)
) ENGINE = InnoDB;

CREATE TABLE connections (
    user_id INT UNSIGNED NOT NULL,
    peer_id INT UNSIGNED NOT NULL,
    CHECK (user_id < peer_id),
    PRIMARY KEY (user_id, peer_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (peer_id) REFERENCES users(id)
) ENGINE = InnoDB;

CREATE TABLE education (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    school_id INT UNSIGNED NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    degree VARCHAR(80) NOT NULL,
    CHECK (end_date IS NULL OR end_date >= start_date),
    UNIQUE (user_id, school_id, start_date, degree),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (school_id) REFERENCES schools(id)
) ENGINE = InnoDB;

CREATE TABLE employment (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    company_id INT UNSIGNED NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    title VARCHAR(120) NOT NULL,
    CHECK (end_date IS NULL OR end_date >= start_date),
    UNIQUE (user_id, company_id, start_date, title),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (company_id) REFERENCES companies(id)
) ENGINE = InnoDB;
