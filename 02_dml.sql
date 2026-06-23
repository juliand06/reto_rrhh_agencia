USE rrhh_agencia;

TRUNCATE TABLE empleados;
INSERT INTO empleados (nombre, apellido, correo) VALUES
('Carlos', 'Gómez', 'carlos.gomez@gmail.com'),
('Ana', 'Martínez', 'amartinez@outlook.com'),
('David', 'López', 'david.lopez@empresa.co'),
('Sofía', 'Rodríguez', 'srodriguez@yahoo.es'),
('Jorge', 'Hernández', 'jorge.h@devcorp.net');