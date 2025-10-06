CREATE TABLE REGION (
    id_region   NUMBER(4)      PRIMARY KEY,
    nom_region  VARCHAR2(255)  NOT NULL
);

CREATE TABLE COMUNA (   
    id_comuna   NUMBER(4)      PRIMARY KEY,
    nom_comuna  VARCHAR2(100)  NOT NULL,
    cod_region  NUMBER(4),
    CONSTRAINT comuna_fk_region FOREIGN KEY (cod_region)
        REFERENCES REGION(id_region)
);

CREATE TABLE PROVEEDOR (
    id_proveedor   NUMBER(5)      PRIMARY KEY,
    nombre_proveedor VARCHAR2(150) NOT NULL,
    rut_proveedor  VARCHAR2(10),
    telefono       VARCHAR2(10),
    email          VARCHAR2(200),
    direccion      VARCHAR2(200),
    cod_comuna     NUMBER(4),
    CONSTRAINT proveedor_fk_comuna FOREIGN KEY (cod_comuna)
        REFERENCES COMUNA(id_comuna)
);

CREATE TABLE MARCA (
    id_marca       NUMBER(3)      PRIMARY KEY,
    nombre_marca   VARCHAR2(25)   NOT NULL
);

CREATE TABLE CATEGORIA (
    id_categoria     NUMBER(3)     PRIMARY KEY,
    nombre_categoria VARCHAR2(255) NOT NULL
);

CREATE TABLE PRODUCTO (
    id_producto      NUMBER(4)      PRIMARY KEY,
    nombre_producto  VARCHAR2(100)  NOT NULL,
    precio_unitario  NUMBER,
    origen_nacional  CHAR(1),
    stock_minimo     NUMBER(3),
    activo           CHAR(1),
    cod_marca        NUMBER(3),
    cod_categoria    NUMBER(3),
    cod_proveedor    NUMBER(5),
    CONSTRAINT producto_fk_marca FOREIGN KEY (cod_marca)
        REFERENCES MARCA(id_marca),
    CONSTRAINT producto_fk_categoria FOREIGN KEY (cod_categoria)
        REFERENCES CATEGORIA(id_categoria),
    CONSTRAINT producto_fk_proveedor FOREIGN KEY (cod_proveedor)
        REFERENCES PROVEEDOR(id_proveedor)
);

CREATE TABLE AFP (
    id_afp  NUMBER GENERATED ALWAYS AS IDENTITY
            (START WITH 210 INCREMENT BY 6),
    nom_afp VARCHAR2(255) NOT NULL,
    CONSTRAINT afp_pk PRIMARY KEY (id_afp)
);

CREATE TABLE SALUD (
    id_salud  NUMBER(4)      PRIMARY KEY,
    nom_salud VARCHAR2(40)   NOT NULL
);

CREATE TABLE MEDIO_PAGO (
    id_mpago    NUMBER(3)     PRIMARY KEY,
    nombre_mpago VARCHAR2(50) NOT NULL
);

CREATE TABLE EMPLEADO (
    id_empleado        NUMBER(4)     PRIMARY KEY,
    rut_empleado       VARCHAR2(10),
    nombre_empleado    VARCHAR2(25)  NOT NULL,
    apellido_paterno   VARCHAR2(25)  NOT NULL,
    apellido_materno   VARCHAR2(25),
    fecha_contratacion DATE,
    sueldo_base        NUMBER(10),
    bono_jefatura      NUMBER(10),
    activo             CHAR(1),
    tipo_empleado      VARCHAR2(25),
    cod_empleado       NUMBER(4),
    cod_salud          NUMBER(4),
    cod_afp            NUMBER(5),
    CONSTRAINT empleado_fk_salud FOREIGN KEY (cod_salud)
        REFERENCES SALUD(id_salud),
    CONSTRAINT empleado_fk_afp FOREIGN KEY (cod_afp)
        REFERENCES AFP(id_afp),
    CONSTRAINT empleado_fk_empleado FOREIGN KEY (cod_empleado)
        REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE ADMINISTRATIVO (
    id_empleado NUMBER(4) PRIMARY KEY,
    CONSTRAINT admin_fk_empleado FOREIGN KEY (id_empleado)
        REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE VENDEDOR (
    id_empleado    NUMBER(4)   PRIMARY KEY,
    comision_venta NUMBER(5,2),
    CONSTRAINT vendedor_fk_empleado FOREIGN KEY (id_empleado)
        REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE VENTA (
    id_venta     NUMBER GENERATED ALWAYS AS IDENTITY
                 (START WITH 5050 INCREMENT BY 3),
    fecha_venta  DATE,
    total_venta  NUMBER(10),
    cod_mpago    NUMBER(3),
    cod_empleado NUMBER(4),
    CONSTRAINT venta_pk PRIMARY KEY (id_venta),
    CONSTRAINT venta_fk_empleado FOREIGN KEY (cod_empleado)
        REFERENCES EMPLEADO(id_empleado),
    CONSTRAINT venta_fk_mediopago FOREIGN KEY (cod_mpago)
        REFERENCES MEDIO_PAGO(id_mpago)
);

CREATE TABLE DETALLE_VENTA (
    cod_venta    NUMBER(4),
    cod_producto NUMBER(4),
    cantidad     NUMBER(6),
    CONSTRAINT detalle_venta_pk PRIMARY KEY (cod_venta, cod_producto),
    CONSTRAINT det_venta_fk_venta FOREIGN KEY (cod_venta)
        REFERENCES VENTA(id_venta),
    CONSTRAINT det_venta_fk_producto FOREIGN KEY (cod_producto)
        REFERENCES PRODUCTO(id_producto)
);