SELECT C.nome as Comune, R.nome as Regione FROM tblRegioni as R 
    INNER JOIN tblComuni as C ON idRegione = regione;

SELECT C.nome as Nome, dataRilevazione as Data, oraRilevazione as Ora, pm10, co2, nox, hc FROM tblComuni as C
    INNER JOIN tblCentraliRilevamenti ON comune = idComune
    INNER JOIN tblOsservazioni ON centraleRilevamento = IDCentraleRilevamento
    ORDER BY Data, Ora, pm10, co2, nox, hc;

SELECT nome FROM tblComuni 
    WHERE nome LIKE "%d%" OR nome LIKE "%o%";

SELECT R.nome as Nome, sogliaCO2 as 'Soglia CO2' FROM tblRegioni as R
    WHERE sogliaCO2 BETWEEN 1500 AND 1800;

SELECT nome, COUNT(pm10) as 'Stazione n.', pm10 as 'Micro gr polveri sottili' FROM tblComuni
    INNER JOIN tblCentraliRilevamenti ON comune = idComune
    INNER JOIN tblOsservazioni ON centraleRilevamento = IDCentraleRilevamento
    ORDER BY nome, pm10
    ORDER BY pm10 DESC;

SELECT tblRegioni.nome, SUM(co2) as 'Totale CO2 rilevato' FROM tblRegioni
    INNER JOIN tblComuni as C ON idRegione = regione
    INNER JOIN tblCentraliRilevamenti ON comune = idComune
    INNER JOIN tblOsservazioni ON centraleRilevamento = IDCentraleRilevamento
    GROUP BY nome, co2
    ORDER BY co2 DESC;

SELECT tblRegioni.nome as 'Regione', tblComuni.nome as 'Comune', COUNT(*) FROM tblRegioni
    INNER JOIN tblComuni as C ON idRegione = regione
    INNER JOIN tblCentraliRilevamenti ON comune = idComune
    INNER JOIN tblOsservazioni ON centraleRilevamento = IDCentraleRilevamento
    GROUP BY tblRegioni.nome, tblComuni.nome
    HAVING co2 > (sogliaCO2 * 2);

