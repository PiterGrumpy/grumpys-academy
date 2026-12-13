# Crear y conectar una base de datos SQLite

library(RSQLite)
library(readxl)
library(xlsx)

con <- dbConnect(RSQLite::SQLite(), 'tienda.db')
dbExecute(con, "CREATE TABLE IF NOT EXISTS productos(
             id INTEGER PRIMARY KEY,
             nombre text,
             precio REAL,
             stock INTEGER
);")

dbExecute(con, "DELETE from productos;")
dbExecute(con, "INSERT INTO productos (nombre, precio, stock)
VALUES ('Laptop', 1200.50, 10);")
dbExecute(con, "INSERT INTO productos (nombre, precio, stock)
VALUES ('Mouse', 25.99, 50);")
dbExecute(con, "INSERT INTO productos (nombre, precio, stock)
VALUES ('Teclado', 45.00, 30);")

res = dbGetQuery(con, "SELECT * FROM productos;")
print(res)
n_productos = dbGetQuery(con, "SELECT COUNT(*) FROM productos;")
print(n_productos)
producto_mas_caro = dbGetQuery(con, "SELECT *
                                      FROM productos
                                      WHERE precio = (SELECT MAX(precio) FROM productos);")
print(producto_mas_caro)
stock_menor20 = dbGetQuery(con, "SELECT COUNT(*)
                                  FROM productos
                                  WHERE stock <= 20;")
print(stock_menor20)

dbExecute(con, "UPDATE productos
                SET precio = precio + 1
                WHERE nombre = 'Laptop'")
print(dbReadTable(con, 'productos'))

dbExecute(con, "DELETE FROM productos WHERE nombre = 'Mouse'")
print(dbReadTable(con, 'productos'))

dbDisconnect(con)

if (dbIsValid(con)) {
  print("Conexión activa")
} else {
  print("No hay conexión activa")
}