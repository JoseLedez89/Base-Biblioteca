CREATE DATABASE biblioteca;
USE biblioteca;

CREATE TABLE autores (
id_autor INT AUTO_INCREMENT,
nombre VARCHAR(100),
nacionalidad VARCHAR(50),
PRIMARY KEY (id_autor)
);

CREATE TABLE categorias (
id_categoria INT AUTO_INCREMENT,
nombre VARCHAR(50),
descripcion VARCHAR(100),
PRIMARY KEY (id_categoria)
);

CREATE TABLE libros (
id_libro INT AUTO_INCREMENT,
titulo VARCHAR(100),
id_autor INT,
id_categoria INT,
año_publicacion INT,
disponibles INT,
PRIMARY KEY (id_libro)
)
PARTITION BY RANGE (id_libro) (
PARTITION p1 VALUES LESS THAN (4),
PARTITION p2 VALUES LESS THAN (7),
PARTITION p3 VALUES LESS THAN (10),
PARTITION p4 VALUES LESS THAN MAXVALUE
);

CREATE TABLE usuarios (
id_usuario INT AUTO_INCREMENT,
nombre VARCHAR(100),
telefono VARCHAR(20),
correo VARCHAR(100),
direccion VARCHAR(150),
PRIMARY KEY (id_usuario)
);

CREATE TABLE prestamos (
id_prestamo INT AUTO_INCREMENT,
id_usuario INT,
fecha_prestamo DATE,
fecha_devolucion DATE,
PRIMARY KEY (id_prestamo)
)
PARTITION BY RANGE (id_prestamo) (
PARTITION p1 VALUES LESS THAN (3),
PARTITION p2 VALUES LESS THAN (5),
PARTITION p3 VALUES LESS THAN (7),
PARTITION p4 VALUES LESS THAN MAXVALUE
);

CREATE TABLE detalle_prestamo (
id_detalle INT AUTO_INCREMENT,
id_prestamo INT,
id_libro INT,
cantidad INT,
PRIMARY KEY (id_detalle)
)
PARTITION BY RANGE (id_detalle) (
PARTITION p1 VALUES LESS THAN (3),
PARTITION p2 VALUES LESS THAN (5),
PARTITION p3 VALUES LESS THAN (7),
PARTITION p4 VALUES LESS THAN MAXVALUE
);

INSERT INTO autores (nombre,nacionalidad) VALUES
('Gabriel Garcia Marquez','Colombia'),
('Julio Verne','Francia'),
('J.K Rowling','Reino Unido');

INSERT INTO categorias (nombre,descripcion) VALUES
('Novela','Libros de narrativa'),
('Ciencia Ficcion','Historias futuristas'),
('Fantasia','Mundos imaginarios');

INSERT INTO libros (titulo,id_autor,id_categoria,año_publicacion,disponibles) VALUES
('Cien años de soledad',1,1,1967,5),
('El amor en los tiempos del colera',1,1,1985,4),
('Cronica de una muerte anunciada',1,1,1981,3),
('Viaje al centro de la Tierra',2,2,1864,6),
('Veinte mil leguas de viaje submarino',2,2,1870,5),
('La vuelta al mundo en 80 dias',2,2,1872,4),
('Harry Potter y la piedra filosofal',3,3,1997,7),
('Harry Potter y la camara secreta',3,3,1998,6),
('Harry Potter y el prisionero de Azkaban',3,3,1999,6);

INSERT INTO usuarios (nombre,telefono,correo,direccion) VALUES
('Juan Perez','4771234567','juan@mail.com','Leon'),
('Maria Lopez','4779876543','maria@mail.com','Leon'),
('Carlos Ramirez','4774561230','carlos@mail.com','Leon'),
('Ana Torres','4777412589','ana@mail.com','Leon'),
('Luis Mendoza','4773692581','luis@mail.com','Leon');

INSERT INTO prestamos (id_usuario,fecha_prestamo,fecha_devolucion) VALUES
(1,'2023-02-10','2023-02-20'),
(2,'2023-05-12','2023-05-22'),
(3,'2024-01-15','2024-01-25'),
(4,'2024-06-10','2024-06-18'),
(5,'2025-03-05','2025-03-15'),
(1,'2025-04-20','2025-04-30');

INSERT INTO detalle_prestamo (id_prestamo,id_libro,cantidad) VALUES
(1,1,1),
(2,2,1),
(3,3,1),
(4,4,1),
(5,5,1),
(6,6,1);





