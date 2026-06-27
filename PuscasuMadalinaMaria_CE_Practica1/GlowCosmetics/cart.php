<?php
require_once("./includes/configuration.php");   
require_once("./includes/database.php");        

session_start(); // Start or resume user session to store the cart

// Get pID parameter, the product that will be added or updated
if(isset($_GET['pID'])) {
    $pID = $_GET['pID'];
} else {
    $pID = 0; // Default value if nothing is received
}

// Get quantity change. Positive adds units, 0 or negative removes.
if(isset($_GET['items'])) {
    $items = $_GET['items'];
} else {
    $items = 1; // Default add one item
}

// Create cart if it doesn't exist
if(!isset($_SESSION["cart"])) {
    $_SESSION["cart"] = array();
}

// Process product update
if($pID != 0) {

    $processed = false; // Flag to check if the product already exists in the cart

    foreach($_SESSION["cart"] as $key => $value) {

        // If the product is already in the cart
        if($value["productId"] == $pID) {

            // If quantity becomes 0, remove product
            if($items == 0 || ($value["items"] + $items == 0)) {
                unset($_SESSION["cart"][$key]);
            } else {
                // Otherwise, update quantity
                $_SESSION["cart"][$key]["items"] += $items;
            }

            $processed = true;
        }
    }

    // If product was not in the cart, add it
    if(!$processed) {
        $data = getQry("SELECT * FROM product WHERE productId = ".$pID);
        $data[0]["items"] = 1; // First time added 1 unit
        array_push($_SESSION["cart"], $data[0]);
    }
}
?>

<?php include "./views/html_header.php" ?>   
<?php include "./views/page_header.php" ?>  

<div class="main separation">

    <!-- Display cart content -->
    <?php include "./views/show_cart.php" ?>

    <?php
    // If the cart has products, show the checkout button
    if(count($_SESSION["cart"]) > 0) {
        ?>
        <div class="cart-button">
            <form id="cart_form" action="check_out.php">
                <button class="button">Comprar</button>
            </form>
        </div>
    <?php
    }
    ?>
</div>

<?php include "./views/page_footer.php" ?> <!-- Footer -->
