<?php
	$h = "127.0.0.1";
	$user = "uvicorn";
	$pass = "uvicorn";
	$db = "dbVerifica";
	
	$connessione = mysqli_connect($h, $user, $pass, $db) or die("non sei riuscito a connetterti");
	
	$nome = $_POST['nome'];
	$rendita = $_POST['rendita'];
	$costoSemina = $_POST['costoSemina'];
	$costoConcimazione = $_POST['costoConcimazione'];
	
	$query = "INSERT INTO Coltura(nome, rendita, costoSemina, costoConcimazione) VALUES ('" . $nome . "', '" . $rendita . "', '" . $costoSemina . "', '" . $costoConcimazione . "')";
	
	$risultato = mysqli_query($connessione, $query) or die("errori di sintassi nella query");
	
	mysqli_close($connessione);
?>
