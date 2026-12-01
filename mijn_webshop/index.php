<?php
include "includes/db.php";

// Haal alle producten uit de database
$producten = $pdo->query("SELECT * FROM producten")->fetchAll();
?>
<!doctype html>
<html lang="nl">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Koop een raceauto</title>
    <link rel="stylesheet" href="style.css" />
  </head>
  <body>

    <?php include "includes/header.php"; ?>

    <div id="producten">
      <?php foreach ($producten as $product) { ?>
        <div class="product-kaart">
          <h3><?php echo htmlspecialchars($product['naam']); ?></h3>
          <a href="detail.php?id=<?php echo htmlspecialchars($product['id']); ?>">
            <img
              src="images/<?php echo htmlspecialchars($product['afbeelding']); ?>"
              alt="<?php echo htmlspecialchars($product['naam']); ?>"
            />
          </a>
          <h5>&euro; <?php echo number_format($product['prijs'], 2, ',', '.'); ?></h5>
          <p>
            <?php echo htmlspecialchars($product['omschrijving']); ?>
          </p>
        </div>
      <?php } ?>
    </div>

    <?php include "includes/footer.php"; ?>
  </body>
</html>