<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}
require_once "includes/auth.php";
require_once "config/database.php";

$totalCustomers   = (int) $pdo->query("SELECT COUNT(*) AS c FROM customers")->fetch()['c'];
$activeLoans      = (int) $pdo->query("SELECT COUNT(*) AS c FROM loans WHERE loan_status = 'Active'")->fetch()['c'];
$pendingApps      = (int) $pdo->query("SELECT COUNT(*) AS c FROM loan_applications WHERE status IN ('Pending','Under Review')")->fetch()['c'];
$totalOutstanding = (float) $pdo->query("SELECT COALESCE(SUM(outstanding_balance),0) AS s FROM loans")->fetch()['s'];

require_once "includes/header.php";

$username = htmlspecialchars($_SESSION['username'] ?? 'User', ENT_QUOTES, 'UTF-8');
$role = trim((string) ($_SESSION['role'] ?? ''));

$canViewCustomers      = in_array($role, ['Administrator', 'Manager', 'Loan Officer', 'Cashier'], true);
$canCreateCustomers    = in_array($role, ['Administrator', 'Loan Officer'], true);
$canViewApplications   = in_array($role, ['Administrator', 'Manager', 'Loan Officer', 'Cashier'], true);
$canAccessApprovals    = in_array($role, ['Administrator', 'Manager', 'Loan Officer'], true);
$canPostPayments       = in_array($role, ['Administrator', 'Cashier'], true);
?>

<style>
    .dashboard-welcome {
        background: #ffffff;
        border-radius: 10px;
        padding: 24px;
        margin-bottom: 24px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
    }

    .dashboard-welcome p {
        margin-bottom: 8px;
    }

    .summary-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 18px;
        margin-bottom: 28px;
    }

    .summary-card {
        background: #b8dfebde;
        border-radius: 10px;
        padding: 20px;
        text-align: center;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
        border-top: 4px solid #032649;
    }

    .summary-title {
        color: #4b5563;
        font-size: 0.9rem;
        margin-bottom: 8px;
        font-weight: 500;
    }

    .summary-value {
        font-size: 1.75rem;
        font-weight: 700;
        color: #2c3e50;
    }

    .module-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 18px;
        margin-top: 20px;
    }

    .module-card {
        background: #ffffff;
        border-radius: 10px;
        padding: 22px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
    }

    .module-card h3 {
        margin-top: 0;
        margin-bottom: 10px;
        color: #2c3e50;
    }

    .module-card p {
        color: #555555;
        min-height: 42px;
        line-height: 1.5;
    }

    .module-card .btn {
        display: inline-block;
        text-decoration: none;
        padding: 10px 14px;
        border-radius: 5px;
    }

    .dashboard-heading {
        margin-bottom: 8px;
    }

    .dashboard-subtitle {
        color: #666666;
        margin-top: 0;
    }
</style>

<h1 class="dashboard-heading">Lending Management System</h1>
<p class="dashboard-subtitle">
    Manage customers, loan applications, approvals, and payments.
</p>

<div class="dashboard-welcome">
    <h2>Welcome, <?= $username ?>!</h2>
    <p>Welcome to your Lending Management System dashboard.</p>
    <p>
        <strong>Your role:</strong>
        <?= htmlspecialchars($role, ENT_QUOTES, 'UTF-8') ?>
    </p>
</div>

<h2>Dashboard Summary</h2>

<div class="summary-grid">
    <div class="summary-card">
        <div class="summary-title">Total Customers</div>
        <div class="summary-value"><?= $totalCustomers ?></div>
    </div>

    <div class="summary-card">
        <div class="summary-title">Active Loans</div>
        <div class="summary-value"><?= $activeLoans ?></div>
    </div>

    <div class="summary-card">
        <div class="summary-title">Pending Applications</div>
        <div class="summary-value"><?= $pendingApps ?></div>
    </div>

    <div class="summary-card">
        <div class="summary-title">Total Outstanding</div>
        <div class="summary-value">&#8369;<?= number_format($totalOutstanding, 2) ?></div>
    </div>
</div>

<h2>System Modules</h2>

<div class="module-grid">
    <?php if ($canViewCustomers): ?>
        <div class="module-card">
            <h3>Customers</h3>
            <p>View and manage customer information.</p>
            <a class="btn" href="customers/index.php">Customer List</a>
        </div>
    <?php endif; ?>

    <?php if ($canCreateCustomers): ?>
        <div class="module-card">
            <h3>Add Customer</h3>
            <p>Register a new customer in the system.</p>
            <a class="btn" href="customers/create.php">Add Customer</a>
        </div>
    <?php endif; ?>

    <?php if ($canViewApplications): ?>
        <div class="module-card">
            <h3>Loan Applications</h3>
            <p>View and manage customer loan applications.</p>
            <a class="btn" href="applications/index.php">Open Applications</a>
        </div>
    <?php endif; ?>

    <?php if ($canAccessApprovals): ?>
        <div class="module-card">
            <h3>Loan Approval</h3>
            <p>Review and process pending applications.</p>
            <a class="btn" href="approvals/index.php">Open Approvals</a>
        </div>
    <?php endif; ?>

    <?php if ($canPostPayments): ?>
        <div class="module-card">
            <h3>Payment Posting</h3>
            <p>Record and process customer loan payments.</p>
            <a class="btn" href="payments/index.php">Open Payments</a>
        </div>
    <?php endif; ?>
</div>

<?php require_once "includes/footer.php"; ?>