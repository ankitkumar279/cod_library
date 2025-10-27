<?php
include 'connection.php';

$game_id = isset($_GET['game_id']) ? (int)$_GET['game_id'] : 0;
$tab = isset($_GET['tab']) ? $_GET['tab'] : 'overview';

$gameStmt = $conn->prepare("SELECT id, name, description, image, banner, release_year, developer, genre FROM games WHERE id = ?");
$gameStmt->bind_param("i", $game_id);
$gameStmt->execute();
$gameRes = $gameStmt->get_result();
$game = $gameRes->fetch_assoc();

if (!$game) {
    die("Game not found. <a href='index.php'>Back to home</a>");
}

$guns = $players = $vehicles = $missions = [];

if ($tab === 'guns') {
  $sql = "SELECT id, name, type, damage, range_level, rate_of_fire, country, image, description 
          FROM guns WHERE game_id = ? ORDER BY name";
  $stmt = $conn->prepare($sql);
  $stmt->bind_param("i", $game_id);
  $stmt->execute();
  $guns = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
}

if ($tab === 'players') {
  $sql = "SELECT id, name, rank, country, kills, group_name, image, description 
          FROM players WHERE game_id = ? ORDER BY name";
  $stmt = $conn->prepare($sql);
  $stmt->bind_param("i", $game_id);
  $stmt->execute();
  $players = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
}

if ($tab === 'vehicles') {
  $sql = "SELECT id, name, category, damage, range_level, country, image, description 
          FROM vehicles WHERE game_id = ? ORDER BY name";
  $stmt = $conn->prepare($sql);
  $stmt->bind_param("i", $game_id);
  $stmt->execute();
  $vehicles = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
}

if ($tab === 'missions') {
  $sql = "SELECT id, title, objective, difficulty, image FROM missions WHERE game_id = ? ORDER BY id";
  $stmt = $conn->prepare($sql);
  $stmt->bind_param("i", $game_id);
  $stmt->execute();
  $missions = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title><?php echo htmlspecialchars($game['name']); ?> — COD Library</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <header class="game-header" style="background-image: url('<?php echo htmlspecialchars($game['banner'] ?: $game['image']); ?>')">
    <div class="overlay">
      <a class="back" href="index.php">← Home</a>
      <h1><?php echo htmlspecialchars($game['name']); ?></h1>
      <p class="lead"><?php echo htmlspecialchars($game['description']); ?></p>
      <p class="meta">Year: <?php echo htmlspecialchars($game['release_year']); ?> | Developer: <?php echo htmlspecialchars($game['developer']); ?> | Genre: <?php echo htmlspecialchars($game['genre']); ?></p>
    </div>
  </header>

  <nav class="game-nav">
    <?php $base = "game.php?game_id=".$game_id; ?>
    <a class="<?php echo $tab === 'overview' ? 'active' : ''; ?>" href="<?php echo $base . '&tab=overview'; ?>">Overview</a>
    <a class="<?php echo $tab === 'missions' ? 'active' : ''; ?>" href="<?php echo $base . '&tab=missions'; ?>">Missions</a>
    <a class="<?php echo $tab === 'vehicles' ? 'active' : ''; ?>" href="<?php echo $base . '&tab=vehicles'; ?>">Vehicles</a>
    <a class="<?php echo $tab === 'players' ? 'active' : ''; ?>" href="<?php echo $base . '&tab=players'; ?>">Players</a>
    <a class="<?php echo $tab === 'guns' ? 'active' : ''; ?>" href="<?php echo $base . '&tab=guns'; ?>">Guns</a>
  </nav>

  <main class="main container">
    <?php if ($tab === 'overview'): ?>
      <section class="overview">
        <h2>About <?php echo htmlspecialchars($game['name']); ?></h2>
        <p><?php echo nl2br(htmlspecialchars($game['description'])); ?></p>
        <p class="meta">Year: <?php echo htmlspecialchars($game['release_year']); ?> | Developer: <?php echo htmlspecialchars($game['developer']); ?> | Genre: <?php echo htmlspecialchars($game['genre']); ?></p>
      </section>

    <?php elseif ($tab === 'guns'): ?>
      <section class="horizontal-list">
        <?php if (count($guns) === 0) echo "<p>No guns found for this game.</p>"; ?>
        <?php foreach($guns as $g): ?>
          <article class="item-card">
            <div class="image-wrapper">
              <img src="<?php echo htmlspecialchars($g['image']); ?>" alt="<?php echo htmlspecialchars($g['name']); ?>">
            </div>
            <h3><?php echo htmlspecialchars($g['name']); ?></h3>
            <p class="meta"><?php echo htmlspecialchars($g['type']); ?> | Damage: <?php echo $g['damage']; ?> | Range: <?php echo htmlspecialchars($g['range_level']); ?> | Rate: <?php echo htmlspecialchars($g['rate_of_fire']); ?> | Country: <?php echo htmlspecialchars($g['country']); ?></p>
            <p class="desc"><?php echo htmlspecialchars($g['description']); ?></p>
          </article>
        <?php endforeach; ?>
      </section>

    <?php elseif ($tab === 'players'): ?>
      <section class="horizontal-list">
        <?php if (count($players) === 0) echo "<p>No players found for this game.</p>"; ?>
        <?php foreach($players as $p): ?>
          <article class="item-card">
            <div class="image-wrapper">
              <img src="<?php echo htmlspecialchars($p['image']); ?>" alt="<?php echo htmlspecialchars($p['name']); ?>">
            </div>
            <h3><?php echo htmlspecialchars($p['name']); ?></h3>
            <p class="meta"><?php echo htmlspecialchars($p['rank']); ?> | Country: <?php echo htmlspecialchars($p['country']); ?> | Kills: <?php echo $p['kills']; ?> | Group: <?php echo htmlspecialchars($p['group_name']); ?></p>
            <p class="desc"><?php echo htmlspecialchars($p['description']); ?></p>
          </article>
        <?php endforeach; ?>
      </section>

    <?php elseif ($tab === 'vehicles'): ?>
      <section class="horizontal-list">
        <?php if (count($vehicles) === 0) echo "<p>No vehicles found for this game.</p>"; ?>
        <?php foreach($vehicles as $v): ?>
          <article class="item-card">
            <div class="image-wrapper">
              <img src="<?php echo htmlspecialchars($v['image']); ?>" alt="<?php echo htmlspecialchars($v['name']); ?>">
            </div>
            <h3><?php echo htmlspecialchars($v['name']); ?></h3>
            <p class="meta"><?php echo htmlspecialchars($v['category']); ?> | Damage: <?php echo $v['damage']; ?> | Range: <?php echo htmlspecialchars($v['range_level']); ?> | Country: <?php echo htmlspecialchars($v['country']); ?></p>
            <p class="desc"><?php echo htmlspecialchars($v['description']); ?></p>
          </article>
        <?php endforeach; ?>
      </section>

    <?php elseif ($tab === 'missions'): ?>
      <section class="horizontal-list">
        <?php if (count($missions) === 0) echo "<p>No missions found for this game.</p>"; ?>
        <?php foreach($missions as $m): ?>
          <article class="item-card">
            <div class="image-wrapper">
              <img src="<?php echo htmlspecialchars($m['image']); ?>" alt="<?php echo htmlspecialchars($m['title']); ?>">
            </div>
            <h3><?php echo htmlspecialchars($m['title']); ?></h3>
            <p class="meta">Difficulty: <?php echo htmlspecialchars($m['difficulty']); ?></p>
            <p class="desc"><?php echo htmlspecialchars($m['objective']); ?></p>
          </article>
        <?php endforeach; ?>
      </section>
    <?php endif; ?>
  </main>

  <footer class="site-footer">
    <p>Call of Duty Library — AnkitKumar</p>
  </footer>
</body>
</html>
