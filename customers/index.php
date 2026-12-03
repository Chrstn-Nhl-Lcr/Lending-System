<?php
if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}
require __DIR__ . '/../config/database.php';

// Read and immediately clear flash messages so they only display once
$successMsg = $_SESSION['success'] ?? '';
$errorMsg = $_SESSION['error'] ?? '';
unset($_SESSION['success'], $_SESSION['error']);

$rows = $pdo->query("SELECT * FROM customers ORDER BY customer_id DESC")->fetchAll();
$customerCount = count($rows);

$role = $_SESSION['role'] ?? '';
$canManageCustomers = in_array($role, ['Administrator', 'Loan Officer'], true);
$columnCount = $canManageCustomers ? 7 : 6;

require __DIR__ . '/../includes/header.php';
?>

<div class="container-fluid py-3">
    <?php if ($successMsg !== ''): ?>
        <div class="alert alert-success alert-dismissible fade show shadow-sm mb-3" role="alert">
            <?= htmlspecialchars((string) $successMsg, ENT_QUOTES, 'UTF-8') ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close" onclick="this.parentElement.remove();">Close</button>
        </div>
    <?php endif; ?>

    <?php if ($errorMsg !== ''): ?>
        <div class="alert alert-danger alert-dismissible fade show shadow-sm mb-3" role="alert">
            <?= htmlspecialchars((string) $errorMsg, ENT_QUOTES, 'UTF-8') ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close" onclick="this.parentElement.remove();">Close</button>
        </div>
    <?php endif; ?>

    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <div>
            <h1 class="h3 fw-semibold mb-0">Customers</h1>
        </div>
        <?php if ($canManageCustomers): ?>
            <a href="create.php" class="btn btn-primary px-3">
                + Add Customer
            </a>
        <?php endif; ?>
    </div>

    <div class="card border-0 shadow-sm rounded-3 overflow-hidden">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light border-bottom">
                    <tr class="text-secondary small text-uppercase">
                        <th scope="col" class="py-3 ps-3">No.</th>
                        <th scope="col" class="py-3">Name</th>
                        <th scope="col" class="py-3">Contact</th>
                        <th scope="col" class="py-3">Occupation</th>
                        <th scope="col" class="py-3 text-end">Monthly Income</th>
                        <th scope="col" class="py-3">Status</th>
                        <?php if ($canManageCustomers): ?>
                            <th scope="col" class="py-3 pe-3 text-center">Action</th>
                        <?php endif; ?>
                    </tr>
                </thead>
                <tbody class="divide-y">
                    <?php if (empty($rows)): ?>
                        <tr>
                            <td colspan="<?= $columnCount ?>" class="text-center text-muted py-5">
                                No customer records found.
                            </td>
                        </tr>
                    <?php else: ?>
                        <?php foreach ($rows as $row): ?>
                            <?php
                                $fullName = trim(($row['first_name'] ?? '') . ' ' . ($row['last_name'] ?? ''));
                                $status = trim((string) ($row['status'] ?? ''));
                                $income = isset($row['monthly_income']) ? (float) $row['monthly_income'] : 0.0;
                                $badgeClass = match (strtolower($status)) {
                                    'active', 'approved' => 'bg-success-subtle text-success-emphasis border border-success-subtle',
                                    'pending' => 'bg-warning-subtle text-warning-emphasis border border-warning-subtle',
                                    'inactive', 'rejected', 'defaulted' => 'bg-secondary-subtle text-secondary-emphasis border border-secondary-subtle',
                                    default => 'bg-info-subtle text-info-emphasis border border-info-subtle',
                                };
                            ?>
                            <tr>
                                <td class="ps-3 text-nowrap text-muted fw-medium">
                                    <?= htmlspecialchars((string) ($row['customer_no'] ?? ''), ENT_QUOTES, 'UTF-8') ?>
                                </td>
                                <td class="fw-semibold text-dark">
                                    <?= htmlspecialchars($fullName !== '' ? $fullName : '—', ENT_QUOTES, 'UTF-8') ?>
                                </td>
                                <td class="text-nowrap">
                                    <?= htmlspecialchars((string) ($row['contact_number'] ?? '—'), ENT_QUOTES, 'UTF-8') ?>
                                </td>
                                <td>
                                    <?= htmlspecialchars((string) (($row['occupation'] ?? '') !== '' ? $row['occupation'] : '—'), ENT_QUOTES, 'UTF-8') ?>
                                </td>
                                <td class="text-end text-nowrap fw-medium">
                                    ₱<?= number_format($income, 2) ?>
                                </td>
                                <td class="text-nowrap">
                                    <span class="badge rounded-pill px-2 py-1 <?= $badgeClass ?>">
                                        <?= htmlspecialchars($status !== '' ? $status : 'Unknown', ENT_QUOTES, 'UTF-8') ?>
                                    </span>
                                </td>
                                <?php if ($canManageCustomers): ?>
                                    <td class="pe-3 text-center text-nowrap">
                                        <div class="d-inline-flex gap-1">
                                            <a href="edit.php?id=<?= (int) ($row['customer_id'] ?? 0) ?>"
                                               class="btn btn-sm btn-outline-secondary">
                                                Edit
                                            </a>
                                            <a href="delete.php?id=<?= (int) ($row['customer_id'] ?? 0) ?>"
                                               class="btn btn-sm btn-outline-danger"
                                               onclick="return confirm('Are you sure you want to delete this customer?');">
                                                Delete
                                            </a>
                                        </div>
                                    </td>
                                <?php endif; ?>
                            </tr>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>

<?php require __DIR__ . '/../includes/footer.php'; ?>