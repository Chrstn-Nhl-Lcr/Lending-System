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

$applicationId = (int) ($_GET['id'] ?? $_POST['id'] ?? 0);
if ($applicationId <= 0) {
    $_SESSION['flash_error'] = 'Invalid loan application ID.';
    header('Location: index.php');
    exit;
}

// Fetch application first so we can verify it exists and show details if needed
$stmt = $pdo->prepare("SELECT application_id, application_no, status FROM loan_applications WHERE application_id = ? LIMIT 1");
$stmt->execute([$applicationId]);
$app = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$app) {
    $_SESSION['flash_error'] = 'Loan application not found.';
    header('Location: index.php');
    exit;
}

// If requested via GET from the table link, perform deletion cleanly
// (or if you prefer two-step POST confirmation, see note below)
if ($_SERVER['REQUEST_METHOD'] === 'GET' || ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['confirm_delete']))) {
    try {
        $deleteStmt = $pdo->prepare("DELETE FROM loan_applications WHERE application_id = ?");
        $deleteStmt->execute([$applicationId]);

        if ($deleteStmt->rowCount() > 0) {
            $_SESSION['flash_success'] = 'Loan application ' . $app['application_no'] . ' deleted successfully.';
        } else {
            $_SESSION['flash_error'] = 'Loan application could not be deleted.';
        }
    } catch (PDOException $e) {
        // Common if schedules, approvals, or releases reference this application_id
        if ($e->getCode() === '23000') {
            $_SESSION['flash_error'] = 'Cannot delete this application because related records (such as approvals, schedules, or releases) exist.';
        } else {
            $_SESSION['flash_error'] = 'Delete failed: ' . $e->getMessage();
        }
    }

    header('Location: index.php');
    exit;
}

header('Location: index.php');
exit;