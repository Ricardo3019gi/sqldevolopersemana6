-- Tabla PACIENTE
CREATE TABLE PACIENTE (
    rut_pac        VARCHAR2(25) PRIMARY KEY,
    dv_pac         CHAR(1) NOT NULL,
    pnombre        VARCHAR2(25) NOT NULL,
    snombre        VARCHAR2(25),
    edad           NUMBER(3),
    telefono       NUMBER(11),
    calle          VARCHAR2(25),
    numeracion     NUMBER(5),
    comuna         VARCHAR2(25),
    ciudad         VARCHAR2(25),
    region         NUMBER(5)
);

-- Tabla MEDICO
CREATE TABLE MEDICO (
    rut_med        NUMBER(8) PRIMARY KEY,
    dv_med         CHAR(1) NOT NULL,
    pnombre        VARCHAR2(25) NOT NULL,
    snombre        VARCHAR2(25),
    papellido      VARCHAR2(25) NOT NULL,
    sapellido      VARCHAR2(25),
    especialidad   VARCHAR2(25)
);

-- Tabla DIGITADOR
CREATE TABLE DIGITADOR (
    id_digitador   NUMBER(2) PRIMARY KEY,
    pnombre        VARCHAR2(25) NOT NULL,
    papellido      VARCHAR2(25) NOT NULL
);

-- Tabla DIAGNOSTICO
CREATE TABLE DIAGNOSTICO (
    cod_diagnostico NUMBER(3) PRIMARY KEY,
    nombre          VARCHAR2(25) NOT NULL
);

-- Tabla RECETA
CREATE TABLE RECETA (
    cod_receta        NUMBER(7) PRIMARY KEY,
    observaciones     VARCHAR2(500),
    fecha_emision     DATE NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    id_digitador      NUMBER(2) NOT NULL,
    pac_rut           VARCHAR2(25) NOT NULL,
    id_diagnostico    NUMBER(3) NOT NULL,
    med_rut           NUMBER(8) NOT NULL,
    id_tipo_receta    NUMBER(3),

    CONSTRAINT receta_digitador_fk FOREIGN KEY (id_digitador)
        REFERENCES DIGITADOR(id_digitador),
    CONSTRAINT receta_paciente_fk FOREIGN KEY (pac_rut)
        REFERENCES PACIENTE(rut_pac),
    CONSTRAINT receta_diagnostico_fk FOREIGN KEY (id_diagnostico)
        REFERENCES DIAGNOSTICO(cod_diagnostico),
    CONSTRAINT receta_medico_fk FOREIGN KEY (med_rut)
        REFERENCES MEDICO(rut_med)
);

-- Tabla MEDICAMENTO
CREATE TABLE MEDICAMENTO (
    cod_medicamento   NUMBER(7) PRIMARY KEY,
    nombre            VARCHAR2(25) NOT NULL,
    tipo_medicamento  NUMBER(3) NOT NULL,
    via_administra    NUMBER(3) NOT NULL
);

-- Tabla DOSIS (relación entre RECETA y MEDICAMENTO)
CREATE TABLE DOSIS (
    id_medicamento    NUMBER(7) NOT NULL,
    id_receta         NUMBER(7) NOT NULL,
    descripcion_dosis VARCHAR2(25) NOT NULL,

    CONSTRAINT dosis_pk PRIMARY KEY (id_medicamento, id_receta),
    CONSTRAINT dosis_medicamento_fk FOREIGN KEY (id_medicamento)
        REFERENCES MEDICAMENTO(cod_medicamento),
    CONSTRAINT dosis_receta_fk FOREIGN KEY (id_receta)
        REFERENCES RECETA(cod_receta)
);

-- Tabla BANCO
CREATE TABLE BANCO (
    cod_banco NUMBER(2) PRIMARY KEY,
    nombre    VARCHAR2(25) NOT NULL
);

-- Tabla PAGO
CREATE TABLE PAGO (
    cod_boleta   NUMBER(6) PRIMARY KEY,
    id_receta    NUMBER(7) NOT NULL,
    fecha_pago   DATE NOT NULL,
    monto_total  NUMBER(10,2) NOT NULL,
    id_banco     NUMBER(2) NOT NULL,

    CONSTRAINT pago_receta_fk FOREIGN KEY (id_receta)
        REFERENCES RECETA(cod_receta),
    CONSTRAINT pago_banco_fk FOREIGN KEY (id_banco)
        REFERENCES BANCO(cod_banco)
);
