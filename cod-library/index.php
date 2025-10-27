<?php
include 'connection.php';
$sql = "SELECT id, name, description, image FROM games ORDER BY name";
$res = $conn->query($sql);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Call of Duty Library</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <header class="site-header">
    <h1>Call of Duty Library</h1>
    <p class="subtitle">Explore games, missions, weapons, vehicles and players</p>
  </header>

  <main class="main">
    <section class="games-grid">
      <?php if ($res && $res->num_rows > 0): ?>
        <?php while($g = $res->fetch_assoc()): ?>
          <article class="game-card">
            <div class="image-wrapper">
              <img src="<?php echo htmlspecialchars($g['image']); ?>" alt="<?php echo htmlspecialchars($g['name']); ?>">
            </div>
            <div class="game-body">
              <h2><?php echo htmlspecialchars($g['name']); ?></h2>
              <p class="desc"><?php echo htmlspecialchars($g['description']); ?></p>
              <a class="btn" href="game.php?game_id=<?php echo (int)$g['id']; ?>">View Details</a>
            </div>
          </article>
        <?php endwhile; ?>
      <?php else: ?>
        <p>No games found.</p>
      <?php endif; ?>
    </section>
  </main>

  <footer class="site-footer">
    <p>Call of Duty Library - Ankit Kumar</p>
  </footer>
</body>
</html>
