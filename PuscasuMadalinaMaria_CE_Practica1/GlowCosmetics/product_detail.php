<?php
require_once("./includes/configuration.php");  
require_once("./includes/database.php");        

// Get product from URL
if (isset($_GET['prd'])) {
    $prd = $_GET['prd'];      
} else {
    header("Location:./Categories.php");  // Redirect if no product is provided
}

// Get product data
$data = getQry("SELECT * FROM product WHERE productId = ".$prd);
?>

<?php include "./views/html_header.php" ?>   
<?php include "./views/page_header.php" ?>  

<div class="main separation">

    <?php
    // Check if product exists
    if (is_array($data) && count($data) > 0) {
    ?>
        <table class="product-table">
            <tr>
                <!-- Product image -->
                <td class="product-column">
                    <img class="product-image" src="./img/<?= $data[0]["productImage"] ?>" />
                </td>

                <!-- Product information -->
                <td class="product-column">
                    <span class="product-name"><?= $data[0]["productName"] ?></span>
                    <br /><br />

                    <span class="product-description"><?= $data[0]["productDescription"] ?></span>
                    <br /><br />

                    <span class="product-price"><?= $data[0]["price"] ?> &#8364;</span>
                    <br /><br />

                    <!-- Add to cart form -->
                    <form id="product_detail_form" action="cart.php">
                        <input type="hidden" name="pID" value="<?= $data[0]["productId"] ?>">
                        <button class="button">Añadir al carrito</button>
                    </form>

                </td>
            </tr>
        </table>
    <?php
    } else {
    ?>
	 <!-- Message when product does not exist -->
        <div class="no-products-message">
            El producto seleccionado no está disponible en este momento.
        </div>
    <?php
}
?>

</div>

<?php include "./views/page_footer.php" ?>  <!-- Footer -->

