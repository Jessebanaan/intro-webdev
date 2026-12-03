<?php
include "includes/db.php";

// Gegevens uit het formulier
$voornaam = htmlspecialchars($_POST['voornaam'] ?? '');
$achternaam = htmlspecialchars($_POST['achternaam'] ?? '');
$email = htmlspecialchars($_POST['email'] ?? '');
$aantal = (int) ($_POST['aantal'] ?? 1);
if ($aantal < 1) {
    $aantal = 1;
}
$productId = (int) ($_POST['product_id'] ?? 0);

// Zoek het bestelde product op in de database
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = ?");
$stmt->execute([$productId]);
$product = $stmt->fetch();
?>
<!doctype html>
<html lang="nl">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Bedankt voor je bestelling</title>
    <link rel="stylesheet" href="style.css" />
  </head>
  <body>

    <?php include "includes/header.php"; ?>

    <div id="producten">
      <div class="product-kaart">
        <?php if ($product) { ?>
          <?php $totaal = $aantal * (float) $product['prijs']; ?>
          <h2>Bedankt, <?php echo $voornaam; ?>!</h2>
          <p>
            Je bestelling van de <strong><?php echo htmlspecialchars($product['naam']); ?></strong> is ontvangen.
          </p>
          <p>
            Naam: <?php echo $voornaam . " " . $achternaam; ?><br>
            E-mail: <?php echo $email; ?><br>
            Aantal: <?php echo htmlspecialchars((string) $aantal); ?><br>
            Totaal: &euro; <?php echo number_format($totaal, 2, ',', '.'); ?>
          </p>
          <a href="index.php">Terug naar overzicht</a>
        <?php } else { ?>
          <h2>Bestelling niet gevonden</h2>
          <p>Er is geen geldig product geselecteerd.</p>
          <a href="index.php">Terug naar overzicht</a>
        <?php } ?>
      </div>
    </div>

    <?php include "includes/footer.php"; ?>
  </body>
</html>