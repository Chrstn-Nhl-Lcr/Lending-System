<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/auth.php'; // Ensures user is logged in

$role = $_SESSION['role'] ?? '';
$canCrudApplications = in_array($role, ['Administrator', 'Loan Officer'], true);
$canApproveApplications = ($role === 'Manager');

$sql = "SELECT
            la.application_id,
            la.application_no,
            la.application_date,
            la.requested_amount,
            la.status,
            CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
            lp.product_name,
            b.branch_name
        FROM loan_applications la
        JOIN customers c ON c.customer_id = la.customer_id
        JOIN loan_products lp ON lp.product_id = la.product_id
        JOIN branches b ON b.branch_id = la.branch_id
        ORDER BY la.application_id DESC";

$rows = $pdo->query($sql)->fetchAll();
require __DIR__ . '/../includes/header.php';
?>

<style>
    .applications-page {
        padding: 1rem 0 2rem;
    }
    .applications-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: center;
        gap: 0.75rem;
        margin-bottom: 1.25rem;
    }
    .applications-title {
        font-size: 1.5rem;
        font-weight: 700;
        color: #111827;
        margin: 0;
        letter-spacing: -0.015em;
    }
    .applications-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 12px;
        box-shadow: 0 4px 16px rgba(15, 23, 42, 0.05);
        overflow: hidden;
    }
    .applications-table-wrap {
        width: 100%;
        overflow-x: auto;
    }
    .applications-table {
        width: 100%;
        border-collapse: collapse;
        margin: 0;
        font-size: 0.925rem;
        color: #1f2937;
    }
    .applications-table thead th {
        background-color: #f8fafc;
        color: #374151;
        font-weight: 600;
        font-size: 0.8rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        padding: 0.85rem 1rem;
        border-bottom: 1px solid #e5e7eb;
        white-space: nowrap;
        vertical-align: middle;
    }
    .applications-table tbody td {
        padding: 0.8rem 1rem;
        border-bottom: 1px solid #edf0f4;
        vertical-align: middle;
    }
    .applications-table tbody tr:last-child td {
        border-bottom: none;
    }
    .applications-table tbody tr:hover {
        background-color: #f9fafb;
    }
    .applications-table .col-amount,
    .applications-table td.num {
        text-align: right;
        white-space: nowrap;
        font-variant-numeric: tabular-nums;
    }
    .applications-table .col-actions,
    .applications-table td.actions {
        text-align: center;
        white-space: nowrap;
    }
    .applications-table .nowrap {
        white-space: nowrap;
    }
    .app-no {
        font-weight: 600;
        color: #0f172a;
        white-space: nowrap;
    }
    .app-badge {
        display: inline-block;
        padding: 0.28rem 0.65rem;
        font-size: 0.75rem;
        font-weight: 600;
        line-height: 1;
        border-radius: 999px;
        white-space: nowrap;
    }
    .app-badge--success {
        background-color: #dcfce7;
        color: #166534;
    }
    .app-badge--warning {
        background-color: #fef3c7;
        color: #92400e;
    }
    .app-badge--danger {
        background-color: #fee2e2;
        color: #991b1b;
    }
    .app-badge--neutral {
        background-color: #f3f4f6;
        color: #4b5563;
    }
    .app-empty {
        text-align: center;
        color: #6b7280;
        padding: 2.25rem 1rem !important;
    }
    .action-group {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 0.375rem;
    }
</style>

<div class="applications-page">
    <div class="applications-header">
        <h1 class="applications-title">Loan Applications</h1>
        <?php if ($canCrudApplications): ?>
            <a href="create.php" class="btn btn-primary">+ Add New Application</a>
        <?php endif; ?>
    </div>

    <?php if (!empty($_SESSION['flash_success'])): ?>
        <div class="alert alert-success"><?= htmlspecialchars($_SESSION['flash_success']) ?></div>
        <?php unset($_SESSION['flash_success']); ?>
    <?php endif; ?>
    <?php if (!empty($_SESSION['flash_error'])): ?>
        <div class="alert alert-danger"><?= htmlspecialchars($_SESSION['flash_error']) ?></div>
        <?php unset($_SESSION['flash_error']); ?>
    <?php endif; ?>

    <div class="applications-card">
        <div class="applications-table-wrap">
            <table class="applications-table">
                <thead>
                    <tr>
                        <th>Application</th>
                        <th>Customer</th>
                        <th>Product</th>
                        <th>Branch</th>
                        <th class="col-amount">Amount</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th class="col-actions">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if (empty($rows)): ?>
                        <tr>
                            <td colspan="8" class="app-empty">No loan applications found.</td>
                        </tr>
                    <?php else: ?>
                        <?php foreach ($rows as $row): ?>
                            <?php
                                $status = (string) ($row['status'] ?? '');
                                $badgeModifier = match (strtolower($status)) {
                                    'approved', 'released', 'active', 'paid' => 'app-badge--success',
                                    'pending', 'for review', 'processing' => 'app-badge--warning',
                                    'rejected', 'cancelled', 'defaulted' => 'app-badge--danger',
                                    default => 'app-badge--neutral',
                                };
                            ?>
                            <tr>
                                <td class="app-no"><?= htmlspecialchars((string) $row['application_no']) ?></td>
                                <td><?= htmlspecialchars((string) $row['customer_name']) ?></td>
                                <td><?= htmlspecialchars((string) $row['product_name']) ?></td>
                                <td class="nowrap"><?= htmlspecialchars((string) $row['branch_name']) ?></td>
                                <td class="num"><?= number_format((float) $row['requested_amount'], 2) ?></td>
                                <td class="nowrap"><?= htmlspecialchars((string) $row['application_date']) ?></td>
                                <td class="nowrap">
                                    <span class="app-badge <?= $badgeModifier ?>"><?= htmlspecialchars($status) ?></span>
                                </td>
                                <td class="actions">
                                    <?php if ($canCrudApplications): ?>
                                        <div class="action-group">
                                            <a href="edit.php?id=<?= (int) $row['application_id'] ?>" class="btn btn-sm btn-outline-dark">Edit</a>
                                            <a href="delete.php?id=<?= (int) $row['application_id'] ?>"
                                               class="btn btn-sm btn-outline-danger"
                                               onclick="return confirm('Are you sure you want to delete this application?');">
                                                Delete
                                            </a>
                                        </div>
                                    <?php elseif ($canApproveApplications): ?>
                                        <a href="../approvals/process.php?id=<?= (int) $row['application_id'] ?>" class="btn btn-sm btn-success">
                                            Review / Approve
                                        </a>
                                    <?php else: ?>
                                        <span class="app-badge app-badge--neutral">View Only</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>

<?php require __DIR__ . '/../includes/footer.php'; ?>