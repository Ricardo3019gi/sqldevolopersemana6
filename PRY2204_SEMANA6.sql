CREATE TABLE MEDICAMENTO (

    cod_medicamento      NUMBER(7) GENERATED ALWAYS AS IDENTITY,
    nombre               VARCHAR2(25) NOT NULL,
    stock_disponible     NUMBER(5) DEFAULT 0 NOT NULL,
    via_administracion   NUMBER(3) NOT NULL

);

ALTER TABLE MEDICAMENTO

ADD CONSTRAINT medicamento_pk
PRIMARY KEY (cod_medicamento);



ALTER TABLE MEDICAMENTO
ADD CONSTRAINT medicamento_tipo_med_fk
FOREIGN KEY (id_tipo_medicamento)
PREFERENCES TIPO_MEDICAMENTO (cod_tipo_medicamento);


ALTER TABLE MEDICAMENTO
ADD CONSTRAINT medicamento_ck_stock_no_neg
CHECK (stock_disponible >= 0);




CREATE TABLE DOSIS (
    id_medicamento      NUMBER(7) GENERATED ALWAYS AS IDENTITY,
    id_receta           NUMBER(7) DEFAULT 0 NOT NULL,
    descripcion_dosis   VARCHAR2(25) NOT NULL
);


ALTER TABLE DOSIS

ADD CONSTRAINT dosis_pk
PRIMARY KEY (id_receta);


CREATE TABLE MEDICO (

    rut_med      NUMBER(8) GENERATED ALWAYS AS IDENTITY,
    dv_med       VARCHAR2(1) NOT NULL,
    pnombre      VARCHAR2(25) NOT NULL,
    snombre      VARCHAR2(25) NOT NULL,
    papellido      VARCHAR2(25) NOT NULL,
    sapellido      VARCHAR2(25) NOT NULL,
    especialidad   VARCHAR2(25) NOT NULL

);

ALTER TABLE MEDICO

ADD CONSTRAINT medico_pk
PRIMARY KEY (rut_med);



CREATE TABLE DIGITADOR (

    id_digitador      NUMBER(8) GENERATED ALWAYS AS IDENTITY,
    pnombre      VARCHAR2(25) NOT NULL,
    papellido      VARCHAR2(25) NOT NULL
);


ALTER TABLE DIGITADOR

ADD CONSTRAINT digitador_pk
PRIMARY KEY (id_digitador);


CREATE TABLE PACIENTE (

    rut_pac      NUMBER(8) GENERATED ALWAYS AS IDENTITY,
    dv_med       VARCHAR2(1) NOT NULL,
    pnombre      VARCHAR2(25) NOT NULL,
    snombre      VARCHAR2(25) NOT NULL,
    edad         DATE NOT NULL,
    teléfono     NUMBER (11) NOT NULL, 
    calle        VARCHAR2 (25) NOT NULL, 
    numeración   NUMBER (5) NOT NULL, 
    comuna       NUMBER (5) NOT NULL,
    ciudad       NUMBER (5) NOT NULL, 
    región       NUMBER (5) NOT NULL
);


ALTER TABLE PACIENTE

ADD CONSTRAINT paciente_pk
PRIMARY KEY (rut_pac);






