# Modelo relacional. Viveros

## Diagrama ER

![diagrama er](./diagrama-er.png)

## Diagrama relacional

![diagrama relacional](./diagrama-relacional.png)

## Backup de la base de datos

Se incluye un fichero `script.sql` generado con pgadmin como backup de la base ded datos realizada.

## Datos tablas

### Tabla `vivero`

| id  | nombre         | latitud    | longitud   |
| --- | -------------- | ---------- | ---------- |
| 21  | Vivero Central | -34.603722 | -58.381592 |
| 22  | Vivero Norte   | -34.590000 | -58.370000 |
| 23  | Vivero Sur     | -34.620000 | -58.390000 |
| 24  | Vivero Este    | -34.610000 | -58.380000 |
| 25  | Vivero Oeste   | -34.605000 | -58.395000 |
| 26  | Vivero Valle   | -34.615000 | -58.385000 |
| 27  | Vivero Monte   | -34.600000 | -58.375000 |
| 28  | Vivero Lago    | -34.608000 | -58.392000 |
| 29  | Vivero Bosque  | -34.612000 | -58.378000 |
| 30  | Vivero Prado   | -34.607000 | -58.382000 |

### Tabla `zona`

| id  | vivero_id | nombre | latitud    | longitud   |
| --- | --------- | ------ | ---------- | ---------- |
| 31  | 21        | Zona A | -34.603800 | -58.381600 |
| 32  | 21        | Zona B | -34.603900 | -58.381700 |
| 33  | 22        | Zona C | -34.590100 | -58.370100 |
| 34  | 22        | Zona D | -34.590200 | -58.370200 |
| 35  | 23        | Zona E | -34.620100 | -58.390100 |
| 36  | 23        | Zona F | -34.620200 | -58.390200 |
| 37  | 24        | Zona G | -34.610100 | -58.380100 |
| 38  | 25        | Zona H | -34.605100 | -58.395100 |
| 39  | 26        | Zona I | -34.615100 | -58.385100 |
| 40  | 27        | Zona J | -34.600100 | -58.375100 |

### Tabla `producto`

| id  | nombre   | precio |
| --- | -------- | ------ |
| 11  | Planta A | 10.50  |
| 12  | Planta B | 15.75  |
| 13  | Planta C | 8.20   |
| 14  | Planta D | 12.00  |
| 15  | Planta E | 9.50   |
| 16  | Planta F | 14.30  |
| 17  | Planta G | 7.80   |
| 18  | Planta H | 11.25  |
| 19  | Planta I | 13.10  |
| 20  | Planta J | 6.90   |

### Tabla `empleado`

| id  | dni       | nombre          | fecha_nacimiento | fecha_ingreso | fecha_fin |
| --- | --------- | --------------- | ---------------- | ------------- | --------- |
| 11  | 12345678A | Juan Pérez      | 1985-03-15       | 2010-01-10    | NULL      |
| 12  | 23456789B | Ana Gómez       | 1990-07-22       | 2012-05-12    | NULL      |
| 13  | 34567890C | Luis Torres     | 1982-11-05       | 2008-09-01    | NULL      |
| 14  | 45678901D | María López     | 1995-02-18       | 2015-03-20    | NULL      |
| 15  | 56789012E | Carlos Ruiz     | 1988-12-30       | 2011-07-15    | NULL      |
| 16  | 67890123F | Laura Díaz      | 1992-06-10       | 2014-08-01    | NULL      |
| 17  | 78901234G | Miguel Sánchez  | 1980-04-25       | 2005-02-10    | NULL      |
| 18  | 89012345H | Sofía Morales   | 1993-09-12       | 2016-06-05    | NULL      |
| 19  | 90123456I | Diego Fernández | 1987-01-07       | 2010-10-10    | NULL      |
| 20  | 01234567J | Lucía Herrera   | 1991-05-20       | 2013-11-11    | NULL      |

### Tabla `cliente_plus`

| id  | dni       | nombre     | fecha_ingreso |
| --- | --------- | ---------- | ------------- |
| 1   | 11111111A | Cliente 1  | 2019-01-10    |
| 2   | 22222222B | Cliente 2  | 2020-02-12    |
| 3   | 33333333C | Cliente 3  | 2018-03-15    |
| 4   | 44444444D | Cliente 4  | 2021-04-20    |
| 5   | 55555555E | Cliente 5  | 2019-05-05    |
| 6   | 66666666F | Cliente 6  | 2020-06-10    |
| 7   | 77777777G | Cliente 7  | 2018-07-25    |
| 8   | 88888888H | Cliente 8  | 2021-08-30    |
| 9   | 99999999I | Cliente 9  | 2019-09-12    |
| 10  | 00000000J | Cliente 10 | 2020-10-01    |

### Tabla `almacenaje_zona_producto`

| zona_id | producto_id | stock |
| ------- | ----------- | ----- |
| 31      | 11          | 50    |
| 31      | 12          | 30    |
| 32      | 13          | 40    |
| 32      | 14          | 25    |
| 33      | 15          | 60    |
| 33      | 16          | 20    |
| 34      | 17          | 35    |
| 35      | 18          | 45    |
| 36      | 19          | 55    |
| 37      | 20          | 15    |

### Tabla `trabaja_empleado_zona`

| empleado_id | zona_id | fecha_asignacion |
| ----------- | ------- | ---------------- |
| 11          | 31      | 2010-01-10       |
| 12          | 32      | 2012-05-12       |
| 13          | 33      | 2008-09-01       |
| 14          | 34      | 2015-03-20       |
| 15          | 35      | 2011-07-15       |
| 16          | 36      | 2014-08-01       |
| 17          | 37      | 2005-02-10       |
| 18          | 38      | 2016-06-05       |
| 19          | 39      | 2010-10-10       |
| 20          | 40      | 2013-11-11       |

### Tabla `empleado_zona_historial`

| id  | empleado_id | zona_id | fecha_asignacion | fecha_finalizacion | valoracion_zona | valoracion_empleado |
| --- | ----------- | ------- | ---------------- | ------------------ | --------------- | ------------------- |
| 1   | 11          | 31      | 2010-01-10       | 2015-01-10         | 8               | 9                   |
| 2   | 12          | 32      | 2012-05-12       | 2017-05-12         | 7               | 8                   |
| 3   | 13          | 33      | 2008-09-01       | 2013-09-01         | 9               | 7                   |
| 4   | 14          | 34      | 2015-03-20       | 2020-03-20         | 6               | 8                   |
| 5   | 15          | 35      | 2011-07-15       | 2016-07-15         | 8               | 9                   |
| 6   | 16          | 36      | 2014-08-01       | 2019-08-01         | 7               | 7                   |
| 7   | 17          | 37      | 2005-02-10       | 2010-02-10         | 8               | 6                   |
| 8   | 18          | 38      | 2016-06-05       | 2021-06-05         | 9               | 9                   |
| 9   | 19          | 39      | 2010-10-10       | 2015-10-10         | 7               | 8                   |
| 10  | 20          | 40      | 2013-11-11       | 2018-11-11         | 6               | 7                   |
