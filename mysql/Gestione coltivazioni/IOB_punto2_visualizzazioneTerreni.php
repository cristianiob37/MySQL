<?php
	$h = "127.0.0.1";
	$user = "uvicorn";
	$pass = "uvicorn";
	$db = "dbVerifica";
	
	$connessione = mysqli_connect($h, $user, $pass, $db) or die("non sei riuscito a connetterti");
	
	$query = "SELECT numeroParticella, superficie, Coltura.nome as Coltivazione, rendita FROM Terreno
				INNER JOIN RelativaA ON Terreni.numeroParticella = RelativaA.numeroParticella
				INNER JOIN Coltura ON idColtura = Coltura.idColtura ORDER BY rendita DESC";
	
	$risultato = mysqli_query($connessione, $query) or die("errori di sintassi nella query");
	echo "<table>";
	echo "<tr>";
	echo "<td>numeroParticella</td>";
	echo "<td>superficie</td>";
	echo "<td>Coltivazione</td>";
	echo "<td>rendita</td>";
	echo "</tr>";
	
	while($riga = mysqli_fetch_array($risultato)) {
		echo "<tr>";
		echo "<td>" . $riga['numeroParticella'] . "</td>";
		echo "<td>" . $riga['superficie'] . "</td>";
		echo "<td>" . $riga['Coltivazione'] . "</td>";
		echo "<td>" . $riga['rendita'] . "</td>";
		echo "</tr>";
	}
	echo "</table>";
	
	mysqli_close($connessione);
?>