CREATE DATABASE dbVerifica;
USE dbVerifica;

CREATE TABLE IF NOT EXISTS Terreno (
	superficie INT NOT NULL,
	numeroParticella CHAR(25) PRIMARY KEY NOT NULL,
	CHECK(superficie > 0)
);

CREATE TABLE IF NOT EXISTS Coltura (
	idColtura INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nome VARCHAR(20) NOT NULL,
	rendita DOUBLE NOT NULL,
	costoSemina DOUBLE,
	costoConcimazione DOUBLE,
	CHECK(costoSemina > 0 AND costoSemina < costoConcimazione),
	CHECK(costoconcimazione > 0),
	CHECK(rendita VALUE BETWEEN 100 AND 100000)
);

CREATE TABLE IF NOT EXISTS Comune (
	nome CHAR(20) NOT NULL PRIMARY KEY,
	cap INT NOT NULL,
	CHECK(cap VALUE BETWEEN 0 AND 99999)
);

CREATE TABLE IF NOT EXISTS Ubicazione (
	idUbicazione INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	numeroParticella CHAR(25) NOT NULL,
	nome CHAR(20) NOT NULL,
	percentuale INT,
	CHECK(percentuale VALUE BETWEEN 0 AND 100),
	FOREIGN KEY(numeroParticella) REFERENCES Terreno(numeroParticella),
	FOREIGN KEY(nome) REFERENCES Comune(nome)
);

CREATE TABLE IF NOT EXISTS RelativaA (
	idRelazione INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	numeroParticella CHAR(25) NOT NULL,
	idColtura INT NOT NULL,
	percentuale INT,
	CHECK(percentuale VALUE BETWEEN 0 AND 100)
	FOREIGN KEY(numeroParticella) REFERENCES Terreno(numeroParticella),
	FOREIGN KEY(idColtura) REFERENCES Coltura(idColtura)
);
