/*
    CORREZZIONE DELLA VERIFICA DEL SICI DEL POME 
*/

CREATE DATABASE dbVerifica;
use dbVerifica

CREATE TABLE IF NOT EXISTS tblComuni (
    nome CHAR(32) NOT NULL,
    CAP CHAR(5) NOT NULL,
    PRIMARY KEY (nome),
    CHECK(CAP LIKE '_____')
);

CREATE TABLE IF NOT EXISTS tblColture(
    nome CHAR(32) NOT NULL,
    rendita FLOAT NOT NULL,
    costoSemina FLOAT DEFAULT 0,
    costoConcimazione FLOAT DEFAULT 0,
    PRIMARY KEY (nome),
    CHECK(costoSemina < costoConcimazione)
);

CREATE TABLE IF NOT EXISTS  tblTerreni(
    numeroParticella CHAR(25) PRIMARY KEY NOT NULL,
    superficie INT,
    percentuale INT NOT NULL,
    coltura CHAR(32) NOT NULL,
    CHECK(superficie > 0),
    CHECK(numeroParticella LIKE 'Par\___\_____\__\___\______\___'),
    FOREIGN KEY (coltura) REFERENCES tblColture(nome)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
);
/*
    CASCADE ->> A CASCATA CAMBIA IL VALORE DELLA FK QUANDO CAMBIO IL SUO VALORE NELL'ALTRA TABELLA
    restrict -->> inibisce l'operazione
    SET DEFAULT
    SET NULL

*/

CREATE TABLE IF NOT EXISTS tblTerrenoUbicatoComune (
    terreno CHAR(25) NOT NULL,
    comune CHAR(32) NOT NULL,
    percentuale INT,
    PRIMARY KEY (terreno, comune),
    CHECK(percentuale BETWEEN 0 ADN 100),
    FOREIGN KEY (terreno) REFERENCES tblTerreni(numeroParticella),
    FOREIGN KEY (comune) REFERENCES tblComuni(nome)
);

CREATE TABLE IF NOT EXISTS tblTerrenoUbicatoComune (
    terreno CHAR(25) NOT NULL,
    comune CHAR(32) NOT NULL,
    percentuale INT,
    PRIMARY KEY (terreno, comune),
    CHECK(percentuale BETWEEN 0 AND 100),
    FOREIGN KEY(terreno) REFERENCES tblTerreni(numeroParticella),
    FOREIGN KEY(comune) REFERENCES tblComuni(nome)
);