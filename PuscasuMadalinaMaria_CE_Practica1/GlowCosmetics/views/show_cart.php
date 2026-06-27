<?php
// Checks if the cart contains any products
if(count($_SESSION["cart"]) > 0) {

    // Stores the total amount of the entire cart
    $totalCartPrice = 0;
?>
    <!-- Main cart table -->
    <table class="cart-table">
        <tr>
            <td class="cart-column"></td>
            <td class="cart-column"><span class="cart-column-title">Name</span></td>
            <td class="cart-column"><span class="cart-column-title">Price</span></td>
            <td class="cart-column"><span class="cart-column-title">Quantity</span></td>
            <td class="cart-column"><span class="cart-column-title">Total</span></td>
            <td class="cart-column"><span class="cart-column-title">Action</span></td>
        </tr>

        <?php 
        // Iterates through each product stored in the session
        foreach($_SESSION["cart"] as $key => $value) {

            // Adds the total amount for this product, price × quantity
            $totalCartPrice += $value["price"] * $value["items"];
        ?>
            <tr>
                <!-- Displays the product image -->
                <td class="cart-column">
                    <img class="cart-image" src="./img/<?= $value["productImage"]?>" />
                </td>

                <!-- Displays the product name -->
                <td class="cart-column">
                    <span class="cart-name"><?= $value["productName"] ?></span>
                </td>

                <!-- Displays the unit price -->
                <td class="cart-column">
                    <span class="cart-price">
                        <?= number_format($value["price"],2, ",", ".") ?> &#8364;
                    </span>
                </td>

                <!-- Displays the selected quantity -->
                <td class="cart-column">
                    <span class="cart-price"><?= $value["items"] ?></span>
                </td>

                <!-- Displays the total amount for this product -->
                <td class="cart-column">
                    <span class="cart-price">
                        <?= number_format($value["items"] * $value["price"],2, ",", ".") ?> &#8364;
                    </span>
                </td>

                <!-- Action buttons for modifying the item in the cart -->
                <td class="cart-column">
                    <!-- Adds one more unit -->
                    <a href="cart.php?pID=<?= $value["productId"] ?>&items=1">
                        <i class="fa fa-plus"></i>
                    </a>
                    <br />
                    <!-- Removes one unit -->
                    <a href="cart.php?pID=<?= $value["productId"] ?>&items=-1">
                        <i class="fa fa-minus"></i>
                    </a>
                    <br /><br />
                    <!-- Removes the product completely -->
                    <a href="cart.php?pID=<?= $value["productId"] ?>&items=0">
                        <i class="fa fa-trash"></i>
                    </a>
                </td>
            </tr>
        <?php } ?>
    </table>

    <br /><br />

    <!-- Displays the total amount of the cart -->
    <div class="cart-total">
        Total a pagar: <?= number_format($totalCartPrice,2, ",", ".") ?> €
    </div>

<?php
} else {
    // Displays a message when the cart is empty
?>
    <p class="cart-error">
        Tu carrito está  vacio.<br />Añade productos para continuar con la compra.
    </p>
<?php
}
?>

