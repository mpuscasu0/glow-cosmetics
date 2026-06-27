<?php
// Executes a SQL query and returns its result
function getQry($qry) { 
		
	 // Connect to database
	$link = mysqli_connect(DBHost, DBUser, DBPass) or die('No se pudo establecer la conexión con la base de datos.Detalle tecnico:' . mysqli_error($link) . '<br>');
	
	// Select database
	mysqli_select_db($link, DBBase) or die('No se ha podido seleccionar la base de datos solicitada.<br>');
	
	// Run the query
	$result = mysqli_query($link, $qry) or die('La consulta no se pudo ejecutar correctamente. ' . mysqli_error($link) . '<br>');
		
	// If query failed
	if($result === false) {
		return false;
	}
		
	// If it's a SELECT but returns no rows
	if(is_object($result)) {
		if($result->num_rows == 0) {
			mysqli_free_result($result);
			mysqli_close($link);
			return true;// Indicates empty result
		}
	} else {
        
		// For INSERT queries return ID of inserted row
		return $link->insert_id;
	}
		
	// Fetch all rows into an array
	$data = array();
	$n = 0;
	while ($line = mysqli_fetch_array($result, MYSQLI_ASSOC)) {
		$data[$n] = $line;
		$n++;
	}
		
	// Cleanup
	mysqli_free_result($result);
	mysqli_close($link);
		
	//Return data
	return $data;
}
?>
