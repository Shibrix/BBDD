CREATE DATABASE CSI_MADRID;
USE CSI_MADRID;

CREATE TABLE persona(
	documento_identidad INT(9),
	nombre VARCHAR(15) NOT NULL,
	ape1 VARCHAR(20) NOT NULL,
	ape2 VARCHAR(20),
	sexo ENUM('H','M') NOT NULL,
	localidad VARCHAR(30),
	pais_provincia VARCHAR(20),
	hijo_de VARCHAR(30),
	y_de VARCHAR(30),
	fecha_nac DATE NOT NULL,
	obervaciones CHAR(80),
	CONSTRAINT pk_pesona PRIMARY KEY (documento_identidad),
	CONSTRAINT chk_per_sex CHECK(sexo='H' OR sexo='M')
	);
	
CREATE TABLE huella(
	id INT(4),
	documento_identidad INT(9),
	mano_izq VARCHAR(50),
	mano_der VARCHAR(50),
	pulgar_izq VARCHAR(50),
	pulgar_der VARCHAR(50),
	indice_izq VARCHAR(50),
	indice_der VARCHAR(50),
	medio_izq VARCHAR(50),
	medio_der VARCHAR(50),
	anular_izq VARCHAR(50),
	anular_der VARCHAR(50),
	auricular_izq VARCHAR(50),
	auricular_der VARCHAR(50),
	CONSTRAINT pk_huella PRIMARY KEY(id),
	CONSTRAINT fk_hue_doc_per_doc FOREIGN KEY(documento_identidad) REFERENCES persona(documento_identidad)
		ON DELETE SET NULL
		ON UPDATE CASCADE
	);

CREATE TABLE resenia(
	said_tipo ENUM('1','2','3','0'),
	said_numero INT(8) AUTO_INCREMENT,
	said_letra char(1),
	codigo_delito INT(3),
	codigo_unidad INT(10),
	TIP INT(7),
	fecha DATETIME,
	documento_identidad INT(9) NOT NULL,
	ordinaria ENUM('S','N') NOT NULL,
	menor ENUM('S','N') NOT NULL,
	verificada ENUM('S','N') NOT NULL,
	no_verificada ENUM('S','N') NOT NULL,
	CONSTRAINT pk_resenia PRIMARY KEY(said_numero,said_tipo,said_letra,codigo_delito,codigo_unidad,TIP,fecha),
	CONSTRAINT fk_res_doc_per_doc FOREIGN KEY(documento_identidad) REFERENCES persona(documento_identidad)
		ON DELETE CASCADE
		ON UPDATE CASCADE,
	CONSTRAINT chk_sai_tip CHECK(said_tipo='1' OR said_tipo='2' OR said_tipo='3' OR said_tipo='0'),
	CONSTRAINT chk_ord CHECK((ordinaria='S' AND menor='N') OR (ordinaria='N' AND menor='S')),
	CONSTRAINT chk_men CHECK((menor='S' AND ordinaria='N') OR (menor='N' AND ordinaria='S')),
	CONSTRAINT chk_ver CHECK((verificada='S' AND no_verificada='N') OR (verificada='N' AND no_verificada='S')),
	CONSTRAINT chk_nov CHECK((no_verificada='S' AND verificada='N') OR (no_verificada='N' AND verificada='S'))
);
	
	
	
	
	