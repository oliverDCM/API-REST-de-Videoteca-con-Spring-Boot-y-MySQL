CREATE DATABASE videoteca;
USE videoteca;
CREATE TABLE genero (id_genero INT AUTO_INCREMENT PRIMARY KEY, descripcion VARCHAR(100) NOT NULL);
CREATE TABLE actor (id_actor INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, nacionalidad VARCHAR(100));
CREATE TABLE pelicula (id_pelicula INT AUTO_INCREMENT PRIMARY KEY, titulo VARCHAR(150) NOT NULL, año_estreno INT NOT NULL, sinopsis TEXT, id_genero INT, FOREIGN KEY (id_genero) REFERENCES genero(id_genero));
CREATE TABLE pelicula_actor (id_pelicula INT, id_actor INT, PRIMARY KEY(id_pelicula, id_actor), FOREIGN KEY (id_pelicula) REFERENCES pelicula(id_pelicula), FOREIGN KEY (id_actor) REFERENCES actor(id_actor));