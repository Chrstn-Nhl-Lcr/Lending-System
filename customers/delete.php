<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

require __DIR__ . '/../config/database.php';

// Ensure PDO throws exceptions so errors are caught cleanly
if ($pdo instanceof PDO) {
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
}

// Check permissions: Administrator and Loan Officer have CRUD on Customers
$role = $_SESSION['role'] ?? '';
if (!in_array($role, ['Administrator', 'Loan Officer'], true)) {
    $_SESSION['error'] = 'Access denied. You do not have permission to delete customers.';
    header('Location: index.php');
    exit;
}

// Require POST for destructive deletes (falls back gracefully if linked directly)
$rawId = $_POST['id'] ?? $_GET['id'] ?? null;
$customerId = filter_var($rawId, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);

if (!$customerId) {
    $_SESSION['error'] = 'Invalid customer ID.';
    header('Location: index.php');
    exit;
}

try {
    $stmt = $pdo->prepare('DELETE FROM customers WHERE customer_id = :id');
    $stmt->execute([':id' => $customerId]);

    if ($stmt->rowCount() > 0) {
        $_SESSION['success'] = 'Customer deleted successfully.';
    } else {
        $_SESSION['error'] = 'Customer not found (it may have already been deleted).';
    }
} catch (PDOException $e) {
    $sqlState = $e->errorInfo[0] ?? (string) $e->getCode();

    if ($sqlState === '23000') {
        $_SESSION['error'] = 'Cannot delete this customer because they have existing loan applications or related records. Set their status to Inactive instead.';
    } else {
        error_log('Customer delete error: ' . $e->getMessage());
        $_SESSION['error'] = 'Unable to delete customer due to a database error.';
    }
}

header('Location: index.php');
exit;