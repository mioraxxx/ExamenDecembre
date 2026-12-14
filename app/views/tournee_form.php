<?php ob_start(); ?>
<h1>Nouvelle tournée</h1>

<form method="POST" action="/tournees">
    <p>
        <label>Date et heure de début<br>
            <input type="datetime-local" name="date_debut" required>
        </label>
    </p>
    <p>
        <label>Date et heure de fin<br>
            <input type="datetime-local" name="date_fin" required>
        </label>
    </p>
    <p>
        <label>Montant de la recette (Ar)<br>
            <input type="number" step="0.01" min="0" name="recette" required>
        </label>
    </p>
    <p>
        <label>Montant du carburant (Ar)<br>
            <input type="number" step="0.01" min="0" name="carburant" required>
        </label>
    </p>

    <button type="submit">Enregistrer</button>
</form>
<?php $content = ob_get_clean(); include __DIR__ . '/layout.php'; ?>