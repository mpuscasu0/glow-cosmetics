<?php
    require_once("./includes/configuration.php");
    require_once("./includes/database.php");
    
    // Check if category parameter exists
    if(isset($_GET['cId'])) {
        $cId = $_GET['cId'];
    } else {
		// If no category was provided, redirect back to the categories page
        header("Location:./Categories.php");
    }
    
    // Fetch all products belonging to the selected category
    $data = getQry("SELECT * FROM product WHERE category_id = ".$cId." ORDER BY productId");
?>

<?php include "./views/html_header.php" ?>
<?php include "./views/page_header.php" ?>

<div class="main separation">

    <?php
    if(is_array($data) && count($data) > 0) {
        foreach($data as $key => $value) {
    ?>

         <!-- Product card -->
        <div class="product-card-wrapper">
            <div class="product-card">

                <!-- Clickable image, opens product detail -->
                <a href="product_detail.php?prd=<?= $value["productId"] ?>">
                    <img class="product-card-image" src="./img/<?= $value["productImage"] ?>" />
                </a>

                <!-- Product info -->
                <div class="product-card-info">

                     <!-- Product name clickable -->
                    <a class="product-card-title" href="product_detail.php?prd=<?= $value["productId"] ?>">
                        <?= $value["productName"] ?>
                    </a>

                    <!-- Descripción -->
                    <p class="product-card-description">
                        <?= $value["productDescription"] ?>
                    </p>

                </div>

            </div>
        </div>

    <?php
        }
    } else {
    ?>
        <!-- Message displayed when no products exist -->
        <div class="no-products-message">
            No hay productos disponibles en esta categoría, pero pronto añadiremos opciones diseñadas especialmente para ti.
        </div>

    <?php
    }
    ?>  

</div>

<?php include "./views/page_footer.php" ?>
