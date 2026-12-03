<?php
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/auth.php';

if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

$role = $_SESSION['role'] ?? '';
if (!in_array($role, ['Administrator', 'Loan Officer'], true)) {
    http_response_code(403);
    exit('Access denied.');
}

$customerId = (int)($_GET['id'] ?? 0);
$error = '';
$success = '';

if (!$customerId) {
    exit("No customer ID specified.");
}

// Fetch existing customer data first so defaults/fallback remain accurate
$stmt = $pdo->prepare("SELECT * FROM customers WHERE customer_id = ? LIMIT 1");
$stmt->execute([$customerId]);
$customer = $stmt->fetch();

if (!$customer) {
    exit("Customer not found.");
}

// Handle form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $firstName = trim($_POST['first_name'] ?? '');
    $lastName = trim($_POST['last_name'] ?? '');
    $contactNumber = trim($_POST['contact_number'] ?? '');
    $occupation = trim($_POST['occupation'] ?? '');
    $monthlyIncome = (float)($_POST['monthly_income'] ?? 0);
    $status = $_POST['status'] ?? ($customer['status'] ?? 'Active');

    if (!in_array($status, ['Active', 'Inactive'], true)) {
        $status = 'Active';
    }

    try {
        $stmt = $pdo->prepare("UPDATE customers 
                               SET first_name = ?, last_name = ?, contact_number = ?, occupation = ?, monthly_income = ?, status = ? 
                               WHERE customer_id = ?");
        $stmt->execute([$firstName, $lastName, $contactNumber, $occupation, $monthlyIncome, $status, $customerId]);
        
        $success = "Customer details updated successfully.";

        // Refresh customer data so the form reflects saved values
        $stmt = $pdo->prepare("SELECT * FROM customers WHERE customer_id = ? LIMIT 1");
        $stmt->execute([$customerId]);
        $customer = $stmt->fetch();
    } catch (PDOException $e) {
        $error = "Update failed: " . $e->getMessage();
    }
}

require __DIR__ . '/../includes/header.php';
?>

<style>
    .form-box-container {
        max-width: 520px;
        margin: 2rem auto;
        background: #ffffff;
        border: 1px solid #dee2e6;
        border-radius: 8px;
        padding: 1.75rem;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
    }
    .form-box-container h2 {
        font-size: 1.35rem;
        margin-bottom: 1.25rem;
        padding-bottom: 0.75rem;
        border-bottom: 1px solid #e9ecef;
    }
</style>

<div class="form-box-container">
    <h2>Edit Customer Details</h2>

    <?php if ($success): ?><div class="alert alert-success"><?= htmlspecialchars($success) ?></div><?php endif; ?>
    <?php if ($error): ?><div class="alert alert-danger"><?= htmlspecialchars($error) ?></div><?php endif; ?>

    <form method="post">
        <div class="mb-3">
            <label class="form-label">First Name</label>
            <input type="text" name="first_name" class="form-control" value="<?= htmlspecialchars($customer['first_name']) ?>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Last Name</label>
            <input type="text" name="last_name" class="form-control" value="<?= htmlspecialchars($customer['last_name']) ?>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Contact Number</label>
            <input type="text" name="contact_number" class="form-control" value="<?= htmlspecialchars($customer['contact_number']) ?>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Occupation</label>
            <input type="text" name="occupation" class="form-control" value="<?= htmlspecialchars($customer['occupation'] ?? '') ?>">
        </div>
        <div class="mb-3">
            <label class="form-label">Monthly Income</label>
            <input type="number" step="0.01" name="monthly_income" class="form-control" value="<?= htmlspecialchars((string)$customer['monthly_income']) ?>" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Status</label>
            <select name="status" class="form-select" required>
                <option value="Active" <?= ($customer['status'] ?? '') === 'Active' ? 'selected' : '' ?>>Active</option>
                <option value="Inactive" <?= ($customer['status'] ?? '') === 'Inactive' ? 'selected' : '' ?>>Inactive</option>
            </select>
        </div>
        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary">Update Customer</button>
            <a href="index.php" class="btn btn-secondary">Back</a>
        </div>
    </form>
</div>

<?php require __DIR__ . '/../includes/footer.php'; ?>