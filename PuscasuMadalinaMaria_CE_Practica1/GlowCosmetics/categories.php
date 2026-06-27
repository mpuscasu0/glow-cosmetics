<?php
	require_once("./includes/configuration.php"); 
	require_once("./includes/database.php"); 
	
	// Fetch all categories sorted by their ID
	$data = getQry("SELECT * FROM category  ORDER BY categoryId");
?>
	<?php include "./views/html_header.php" ?>  
	<?php include "./views/page_header.php" ?>  

	<div class="main separation">
	
	     <?php
	     if(is_array($data) && count($data) > 0) {
		    ?>
	       <table class="category-table">
		        <?php
				foreach($data as $key => $value) {
		           ?>
	              <tr>
				  <!-- Category name, clickable link to products of that category -->
			         <td class="category-column"><a href="products.php?cId=<?= $value["categoryId"] ?>"><?= $value["categoryName"] ?></a></td>
			         <td class="category-column"><img class="category-image" src="./img/<?= $value["categoryImage"]?>" /></td>
		           </tr>
				   <?php
				}
				?>
	        </table>
	     <?php
		} else {
?>
    <!-- Message displayed when no categories exist -->
    <div class="no-products-message">
        No hay categorías disponibles en este momento.
    </div>
<?php
}
?>
</div>

<?php include "./views/page_footer.php" ?> <!-- Footer -->

