CREATE DATABASE IF NOT EXISTS universidad;
USE universidad;

CREATE TABLE depto (
    id INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE estudiante (
    id INT PRIMARY KEY,
    nom1 VARCHAR(50) NOT NULL,
    nom2 VARCHAR(50) NULL,      
    ape1 VARCHAR(50) NOT NULL,
    ape2 VARCHAR(50) NULL       
);

CREATE TABLE profesor (
    id INT PRIMARY KEY,
    nom1 VARCHAR(50) NOT NULL,
    nom2 VARCHAR(50) NULL,     
    ape1 VARCHAR(50) NOT NULL,
    ape2 VARCHAR(50) NULL,      
    id_depto INT NOT NULL,
    CONSTRAINT fk_profesor_depto 
        FOREIGN KEY (id_depto) REFERENCES depto(id)
);

CREATE TABLE cursos (
    id INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    horario VARCHAR(100) NOT NULL,
    id_prof INT NOT NULL,
    id_depto INT NOT NULL,
    CONSTRAINT fk_cursos_profesor 
        FOREIGN KEY (id_prof) REFERENCES profesor(id),
    CONSTRAINT fk_cursos_depto 
        FOREIGN KEY (id_depto) REFERENCES depto(id)
);


CREATE TABLE est_cursos (
    id_curso INT NOT NULL,
    id_est INT NOT NULL,
    PRIMARY KEY (id_curso, id_est),
    CONSTRAINT fk_estcursos_curso 
        FOREIGN KEY (id_curso) REFERENCES cursos(id),
    CONSTRAINT fk_estcursos_estudiante 
        FOREIGN KEY (id_est) REFERENCES estudiante(id)
);