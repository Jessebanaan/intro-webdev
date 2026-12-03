<?php
include "includes/db.php";

// Welk product wordt besteld
$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch();
?>
<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo $product ? "Bestellen: " . htmlspecialchars($product['naam']) : "Bestellen"; ?></title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <?php include "includes/header.php"; ?>

    <div id="producten">
        <div class="product-kaart">
            <?php if ($product) { ?>
                <h2>Bestellen: <?php echo htmlspecialchars($product['naam']); ?></h2>
                <p>&euro; <?php echo number_format($product['prijs'], 2, ',', '.'); ?></p>

                <form action="bedankt.php" method="post" class="formulier">
                    <input type="hidden" name="product_id" value="<?php echo htmlspecialchars($product['id']); ?>">

                    <div class="veld">
                        <label for="voornaam">Voornaam</label>
                        <input type="text" id="voornaam" name="voornaam" placeholder="Hoi" required>
                    </div>

                    <div class="veld">
                        <label for="achternaam">Achternaam</label>
                        <input type="text" id="achternaam" name="achternaam" placeholder="Hallo" required>
                    </div>

                    <div class="veld">
                        <label for="email">E-mailadres</label>
                        <input type="email" id="email" name="email" required>
                    </div>

                    <div class="veld">
                        <label for="aantal">Aantal</label>
                        <input type="number" id="aantal" name="aantal" min="1" max="10" value="1" required>
                    </div>

                    <div class="veld vinkje">
                        <input type="checkbox" id="voorwaarden" name="voorwaarden" required>
                        <label for="voorwaarden">Ik ga akkoord met de voorwaarden</label>
                    </div>

                    <input type="submit" value="Bestelling plaatsen" class="knop">
                </form>
            <?php } else { ?>
                <h2>Product niet gevonden</h2>
                <p>Dit product bestaat niet.</p>
                <a href="index.php">Terug naar overzicht</a>
            <?php } ?>
        </div>
    </div>

    <?php include "includes/footer.php"; ?>
</body>
</html>