<?php
include "includes/db.php";

// Haal het id uit de URL (bijv. detail.php?id=2)
$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

// Haal precies één product op met een prepared statement
$stmt = $pdo->prepare("SELECT * FROM producten WHERE id = :id");
$stmt->execute(['id' => $id]);
$product = $stmt->fetch();
?>
<!doctype html>
<html lang="nl">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>
      <?php echo $product ? htmlspecialchars($product['naam']) : 'Product niet gevonden'; ?>
    </title>
    <link rel="stylesheet" href="style.css" />
  </head>
  <body>

    <?php include "includes/header.php"; ?>

    <div class="detail-container">
      <?php if ($product) { ?>
        <h1><?php echo htmlspecialchars($product['naam']); ?></h1>
        <img
          src="images/<?php echo htmlspecialchars($product['afbeelding']); ?>"
          alt="<?php echo htmlspecialchars($product['naam']); ?>"
        />
        <p class="prijs">&euro; <?php echo number_format($product['prijs'], 2, ',', '.'); ?></p>
        <p><?php echo htmlspecialchars($product['omschrijving']); ?></p>
        <a href="index.php" class="knop">Terug naar overzicht</a>
      <?php } else { ?>
        <h1>Raceauto niet gevonden</h1>
        <p>Dit product bestaat niet of de link is onjuist.</p>
        <a href="index.php" class="knop">Terug naar overzicht</a>
      <?php } ?>
    </div>

    <?php include "includes/footer.php"; ?>
  </body>
</html>