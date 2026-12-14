<?php ob_start(); ?>
<h1>Nouvelle panne</h1>

<form method="POST" action="/pannes">
    <p>
        <label>Moto<br>
            <select name="moto_id" required>
                <?php foreach ($motos as $m): ?>
                    <option value="<?= $m['id'] ?>"><?= htmlspecialchars($m['immatriculation']) ?></option>
                <?php endforeach; ?>
            </select>
        </label>
    </p>
    <p>
        <label>Date de début<br>
            <input type="date" name="date_debut" required>
        </label>
    </p>
    <p>
        <label>Date de fin<br>
            <input type="date" name="date_fin" required>
        </label>
    </p>
    <button type="submit">Enregistrer</button>
</form>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>