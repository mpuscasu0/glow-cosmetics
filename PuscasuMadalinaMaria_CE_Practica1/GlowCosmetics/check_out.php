<?php
require_once("./includes/configuration.php"); 
require_once("./includes/database.php");      

session_start(); 

// Create cart array if no cart exists yet
if(!isset($_SESSION["cart"])) {
    $_SESSION["cart"] = array();
}

// Check if the checkout form was submitted
if(isset($_GET["check-out"])) {

    // Read form fields
    $name    = $_GET["name"];
    $surname = $_GET["surname"];
    $address = $_GET["address"];
    $email   = $_GET["email"];
    $phone   = $_GET["phone"];

    // Validate required fields
    if(trim($name) == "" ||
       trim($surname) == "" ||
       trim($address) == "" ||
       trim($email) == "" ||
       trim($phone) == "") {

        // Error message shown above the form
        $message = "Error! Por favor, completa todos los campos para continuar.";

    } else {

        // Insert customer in database
        $qry = "INSERT INTO customer (first_name, last_name, address, email, phone) VALUES("
                ."'".$name."',"
                ."'".$surname."',"
                ."'".$address."',"
                ."'".$email."',"
                ."'".$phone."')";
        $clientId = getQry($qry); // Returns new customer ID

        // Insert order header
        $status = "Enviado";

        $qry = "INSERT INTO order_header (customer_id, order_date, status) VALUES("
                ."'".$clientId."',"
                ."'".date("Y-m-d H:i:s")."',"
                ."'".$status."')";
        $orderId = getQry($qry); // Returns new order ID

        // Insert order detail for each product in the cart
        foreach($_SESSION["cart"] as $key => $value) {

            $qry = "INSERT INTO order_detail (orderId, productId, quantity, price, subtotal) VALUES("
                    ."'".$orderId."',"
                    ."'".$value["productId"]."',"
                    ."'".$value["items"]."',"
                    ."'".$value["price"]."',"
                    ."'".$value["subtotal"]."')";
            getQry($qry);
        }

        // Redirect to success page
        header("Location: ./order_success.php");
    }

} else {

    // Default values when entering the page for the first time
    $message = "";
    $name = "";
    $surname = "";
    $address = "";
    $email = "";
    $phone = "";
}
?>
<?php include "./views/html_header.php" ?>  
<?php include "./views/page_header.php" ?> 

<div class="main separation">

    <!-- Show the cart above the form -->
    <?php include "./views/show_cart.php" ?>

    <?php if(count($_SESSION["cart"]) > 0) { ?>
    <div>
        <!-- Checkout form -->
        <form id="check_out_form" action="check_out.php">
            <div class="check-out-form">

                <!-- Informational message -->
                <div class="check-out-field">
                    <span class="checkout-message"><?= $message ?></span>
                </div>

                <!-- Hidden field used to detect submission -->
                <input type="hidden" name="check-out" value="yes" />

                <!-- Customer name -->
                <div class="check-out-field">
                    <label class="text" for="name">Nombre: </label>
                    <input type="text" class="field" name="name" maxlength="60" value="<?=$name?>" />
                </div>

                <!-- Customer surname -->
                <div class="check-out-field">
                    <label class="text" for="surname">Apellido: </label>
                    <input type="text" class="field" name="surname" maxlength="60" value="<?=$surname?>" />
                </div>

                <!-- Customer address -->
                <div class="check-out-field">
                    <label class="text" for="address">Dirección: </label>
                    <input type="text" class="field" name="address" maxlength="100" value="<?=$address?>" />
                </div>

                <!-- Customer email -->
                <div class="check-out-field">
                    <label class="text" for="email">Correo electrónico: </label>
                    <input type="text" class="field" name="email" maxlength="60" value="<?=$email?>" />
                </div>

                <!-- Customer phone -->
                <div class="check-out-field">
                    <label class="text" for="phone">Teléfono: </label>
                    <input type="text" class="field" name="phone" maxlength="20" value="<?=$phone?>" />
                </div>

                <!-- Confirm button -->
                <div class="cart-button">
                    <button class="button">Confirmar pedido</button>
                </div>

            </div>
        </form>
    </div>
    <?php } ?>

</div>

<?php include "./views/page_footer.php" ?> <!-- Footer -->
