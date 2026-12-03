<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/auth.php';

$role = $_SESSION['role'] ?? '';
if (!in_array($role, ['Administrator', 'Loan Officer'], true)) {
    http_response_code(403);
    exit('Access denied.');
}

$applicationId = (int) ($_GET['id'] ?? 0);
$error = '';
$success = '';

if (!$applicationId) {
    exit('No application ID specified.');
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $status = trim((string) ($_POST['status'] ?? ''));
    $remarks = trim((string) ($_POST['remarks'] ?? ''));
    $allowedStatuses = ['Pending', 'Under Review', 'Approved', 'Rejected', 'Cancelled'];

    if (!in_array($status, $allowedStatuses, true)) {
        $error = 'Invalid application status selected.';
    } else {
        try {
            $stmt = $pdo->prepare(
                "UPDATE loan_applications
                 SET status = ?, remarks = ?
                 WHERE application_id = ?"
            );
            $stmt->execute([$status, $remarks, $applicationId]);
            $success = 'Application updated successfully.';
        } catch (Throwable $e) {
            $error = 'Error: ' . $e->getMessage();
        }
    }
}

$stmt = $pdo->prepare("SELECT * FROM loan_applications WHERE application_id = ? LIMIT 1");
$stmt->execute([$applicationId]);
$app = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$app) {
    exit('Application not found.');
}

$currentStatus = (string) ($app['status'] ?? 'Pending');
$statusOptions = ['Pending', 'Under Review', 'Approved', 'Rejected', 'Cancelled'];

require __DIR__ . '/../includes/header.php';
?>

<style>
    .edit-app-wrapper {
        max-width: 680px;
        margin: 1.5rem auto;
    }
    .edit-app-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 12px;
        box-shadow: 0 4px 16px rgba(15, 23, 42, 0.05);
        padding: 1.75rem 2rem;
    }
    .edit-app-header {
        border-bottom: 1px solid #edf0f4;
        padding-bottom: 1rem;
        margin-bottom: 1.5rem;
    }
    .edit-app-title {
        font-size: 1.35rem;
        font-weight: 600;
        color: #111827;
        margin: 0;
    }
    .edit-app-subtitle {
        font-size: 0.875rem;
        color: #6b7280;
        margin-top: 0.25rem;
        margin-bottom: 0;
    }
    .edit-app-card .form-label {
        font-size: 0.875rem;
        font-weight: 500;
        color: #374151;
        margin-bottom: 0.375rem;
    }
    .edit-app-card .form-control,
    .edit-app-card .form-select {
        border-color: #d1d5db;
        border-radius: 8px;
        padding: 0.55rem 0.75rem;
        font-size: 0.95rem;
    }
    .edit-app-card .form-control:focus,
    .edit-app-card .form-select:focus {
        border-color: #2563eb;
        box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
    }
    .edit-app-card textarea.form-control {
        min-height: 110px;
        resize: vertical;
    }
    .edit-app-actions {
        display: flex;
        align-items: center;
        gap: 0.625rem;
        margin-top: 1.5rem;
        padding-top: 1.25rem;
        border-top: 1px solid #edf0f4;
    }
    @media (max-width: 576px) {
        .edit-app-card {
            padding: 1.25rem;
        }
    }
</style>

<div class="edit-app-wrapper">
    <div class="edit-app-card">
        <div class="edit-app-header">
            <h1 class="edit-app-title">Edit Loan Application</h1>
            <p class="edit-app-subtitle">Update application status and review remarks.</p>
        </div>

        <?php if ($success): ?>
            <div class="alert alert-success"><?= htmlspecialchars($success) ?></div>
        <?php endif; ?>
        <?php if ($error): ?>
            <div class="alert alert-danger"><?= htmlspecialchars($error) ?></div>
        <?php endif; ?>

        <form method="post">
            <div class="mb-3">
                <label class="form-label">Application No</label>
                <input type="text" class="form-control bg-light" value="<?= htmlspecialchars((string) $app['application_no']) ?>" disabled>
            </div>

            <div class="mb-3">
                <label class="form-label" for="status">Status</label>
                <select id="status" name="status" class="form-select">
                    <?php foreach ($statusOptions as $option): ?>
                        <option value="<?= htmlspecialchars($option) ?>" <?= $currentStatus === $option ? 'selected' : '' ?>>
                            <?= htmlspecialchars($option) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label" for="remarks">Remarks</label>
                <textarea id="remarks" name="remarks" class="form-control" placeholder="Add notes or remarks..."><?= htmlspecialchars((string) ($app['remarks'] ?? '')) ?></textarea>
            </div>

            <div class="edit-app-actions">
                <button type="submit" class="btn btn-primary">Update Application</button>
                <a href="index.php" class="btn btn-secondary">Back</a>
            </div>
        </form>
    </div>
</div>

<?php require __DIR__ . '/../includes/footer.php'; ?>