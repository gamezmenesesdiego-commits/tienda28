CREATE TABLE "Departamento" (
  "id_departamento" integer PRIMARY KEY,
  "nombre_departamento" varchar(100)
);

CREATE TABLE "municipio" (
  "id_municipio" integer PRIMARY KEY
);

CREATE TABLE "empleados" (
  "id_empleados" integer PRIMARY KEY,
  "nombre_Empleados" varchar(100),
  "apellido" varchar(100),
  "direccion_empleados" varchar(100),
  "correo_electronico" varchar(100),
  "fecha_nacimiento" date
);

CREATE TABLE "Clientes" (
  "id_Clientes" integer PRIMARY KEY,
  "nombre_Cliente" varchar(100),
  "apellido" varchar(100),
  "documento" varchar(100),
  "direccion_empleados" varchar(100),
  "telefono" varchar(20),
  "correo_electronico" varchar(100),
  "fecha_nacimiento" date,
  "id_municipio" integer
);

CREATE TABLE "Cargos" (
  "id_Cargos" integer PRIMARY KEY,
  "nombre_cargos" varchar(100),
  "id_empleados" integer
);

CREATE TABLE "Productos" (
  "id_Productos" integer PRIMARY KEY,
  "nombre" varchar(100),
  "describcion" varchar(200),
  "precio" decimal(10,2),
  "stock" integer,
  "id_provedores" integer
);

CREATE TABLE "Provedores" (
  "id_Provedores" integer PRIMARY KEY,
  "nombre" varchar(100),
  "nit" varchar(50) UNIQUE,
  "direccion" varchar(100),
  "telefono" varchar(20),
  "correo" vrachar(100),
  "id_municipio" integer
);

CREATE TABLE "Area_de_trabajo" (
  "id_Area_de_trabajo" integer PRIMARY KEY,
  "nombre_area_de_trabajo" varchar,
  "id_empleados" integer
);

CREATE TABLE "facturas_de_ventas" (
  "id_facturas_de_ventas" integer PRIMARY KEY,
  "fecha" date,
  "total" decimal(12,2),
  "id_clientes" integer,
  "id_empleados" integer
);

CREATE TABLE "detalles_facturas_de_ventas" (
  "id_detalles" integer PRIMARY KEY,
  "id_Facturas_de_ventas" int,
  "id_productos" integer,
  "cantidad" integer,
  "subtotal" "Decimal(12,2)"
);

ALTER TABLE "municipio" ADD FOREIGN KEY ("id_municipio") REFERENCES "Departamento" ("id_departamento");

CREATE TABLE "Area_de_trabajo_Cargos" (
  "Area_de_trabajo_id_Area_de_trabajo" integer,
  "Cargos_id_Cargos" integer,
  PRIMARY KEY ("Area_de_trabajo_id_Area_de_trabajo", "Cargos_id_Cargos")
);

ALTER TABLE "Area_de_trabajo_Cargos" ADD FOREIGN KEY ("Area_de_trabajo_id_Area_de_trabajo") REFERENCES "Area_de_trabajo" ("id_Area_de_trabajo");

ALTER TABLE "Area_de_trabajo_Cargos" ADD FOREIGN KEY ("Cargos_id_Cargos") REFERENCES "Cargos" ("id_Cargos");


ALTER TABLE "empleados" ADD FOREIGN KEY ("id_empleados") REFERENCES "Cargos" ("id_Cargos");

ALTER TABLE "empleados" ADD FOREIGN KEY ("id_empleados") REFERENCES "Area_de_trabajo" ("id_Area_de_trabajo");

ALTER TABLE "Provedores" ADD FOREIGN KEY ("id_Provedores") REFERENCES "Productos" ("id_Productos");

ALTER TABLE "Clientes" ADD FOREIGN KEY ("id_Clientes") REFERENCES "municipio" ("id_municipio");

ALTER TABLE "Provedores" ADD FOREIGN KEY ("id_municipio") REFERENCES "municipio" ("id_municipio");

CREATE TABLE "facturas_de_ventas_Clientes" (
  "facturas_de_ventas_id_facturas_de_ventas" integer,
  "Clientes_id_Clientes" integer,
  PRIMARY KEY ("facturas_de_ventas_id_facturas_de_ventas", "Clientes_id_Clientes")
);

ALTER TABLE "facturas_de_ventas_Clientes" ADD FOREIGN KEY ("facturas_de_ventas_id_facturas_de_ventas") REFERENCES "facturas_de_ventas" ("id_facturas_de_ventas");

ALTER TABLE "facturas_de_ventas_Clientes" ADD FOREIGN KEY ("Clientes_id_Clientes") REFERENCES "Clientes" ("id_Clientes");


ALTER TABLE "facturas_de_ventas" ADD FOREIGN KEY ("id_facturas_de_ventas") REFERENCES "empleados" ("id_empleados");

ALTER TABLE "detalles_facturas_de_ventas" ADD FOREIGN KEY ("id_detalles") REFERENCES "facturas_de_ventas" ("id_facturas_de_ventas");

ALTER TABLE "detalles_facturas_de_ventas" ADD FOREIGN KEY ("id_detalles") REFERENCES "Productos" ("id_Productos");
