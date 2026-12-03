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

$error = '';
$success = '';

// Fetch dropdown options
$customers = $pdo->query(
    "SELECT customer_id, customer_no, first_name, last_name
     FROM customers
     ORDER BY last_name ASC, first_name ASC"
)->fetchAll(PDO::FETCH_ASSOC);

$products = $pdo->query(
    "SELECT product_id, product_name, term_months
     FROM loan_products
     ORDER BY product_name ASC"
)->fetchAll(PDO::FETCH_ASSOC);

$branches = $pdo->query(
    "SELECT branch_id, branch_name
     FROM branches
     ORDER BY branch_name ASC"
)->fetchAll(PDO::FETCH_ASSOC);

// Default form values
$formData = [
    'application_no'   => 'APP-' . date('Ymd') . '-' . strtoupper(substr(bin2hex(random_bytes(2)), 0, 4)),
    'customer_id'      => (int) ($_POST['customer_id'] ?? 0),
    'product_id'       => (int) ($_POST['product_id'] ?? 0),
    'branch_id'        => (int) ($_POST['branch_id'] ?? 0),
    'requested_amount' => $_POST['requested_amount'] ?? '',
    'application_date' => $_POST['application_date'] ?? date('Y-m-d'),
    'status'           => $_POST['status'] ?? 'Pending',
    'remarks'          => trim((string) ($_POST['remarks'] ?? '')),
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $applicationNo   = trim((string) ($_POST['application_no'] ?? ''));
    $customerId      = (int) ($_POST['customer_id'] ?? 0);
    $productId       = (int) ($_POST['product_id'] ?? 0);
    $branchId        = (int) ($_POST['branch_id'] ?? 0);
    $requestedAmount = (float) ($_POST['requested_amount'] ?? 0);
    $applicationDate = trim((string) ($_POST['application_date'] ?? date('Y-m-d')));
    $status          = trim((string) ($_POST['status'] ?? 'Pending'));
    $remarks         = trim((string) ($_POST['remarks'] ?? ''));

    $allowedStatuses = ['Pending', 'Under Review', 'Approved', 'Rejected', 'Cancelled'];

    $formData = [
        'application_no'   => $applicationNo,
        'customer_id'      => $customerId,
        'product_id'       => $productId,
        'branch_id'        => $branchId,
        'requested_amount' => $_POST['requested_amount'] ?? '',
        'application_date' => $applicationDate,
        'status'           => $status,
        'remarks'          => $remarks,
    ];

    if ($applicationNo === '') {
        $error = 'Application number is required.';
    } elseif ($customerId <= 0) {
        $error = 'Please select a customer.';
    } elseif ($productId <= 0) {
        $error = 'Please select a loan product.';
    } elseif ($branchId <= 0) {
        $error = 'Please select a branch.';
    } elseif ($requestedAmount <= 0) {
        $error = 'Requested amount must be greater than zero.';
    } elseif (!in_array($status, $allowedStatuses, true)) {
        $error = 'Invalid application status selected.';
    } else {
        try {
            $stmt = $pdo->prepare(
                "INSERT INTO loan_applications (
                    application_no,
                    customer_id,
                    product_id,
                    branch_id,
                    requested_amount,
                    application_date,
                    status,
                    remarks
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
            );
            $stmt->execute([
                $applicationNo,
                $customerId,
                $productId,
                $branchId,
                $requestedAmount,
                $applicationDate,
                $status,
                $remarks,
            ]);

            $success = 'Loan application created successfully.';
            $formData['application_no'] = 'APP-' . date('Ymd') . '-' . strtoupper(substr(bin2hex(random_bytes(2)), 0, 4));
            $formData['customer_id'] = 0;
            $formData['product_id'] = 0;
            $formData['branch_id'] = 0;
            $formData['requested_amount'] = '';
            $formData['application_date'] = date('Y-m-d');
            $formData['status'] = 'Pending';
            $formData['remarks'] = '';
        } catch (Throwable $e) {
            $error = 'Error creating application: ' . $e->getMessage();
        }
    }
}

require __DIR__ . '/../includes/header.php';
?>

<style>
    .create-app-wrapper {
        max-width: 740px;
        margin: 1.5rem auto;
    }
    .create-app-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 12px;
        box-shadow: 0 4px 16px rgba(15, 23, 42, 0.05);
        padding: 1.75rem 2rem;
    }
    .create-app-header {
        border-bottom: 1px solid #edf0f4;
        padding-bottom: 1rem;
        margin-bottom: 1.5rem;
    }
    .create-app-title {
        font-size: 1.35rem;
        font-weight: 600;
        color: #111827;
        margin: 0;
    }
    .create-app-subtitle {
        font-size: 0.875rem;
        color: #6b7280;
        margin-top: 0.25rem;
        margin-bottom: 0;
    }
    .create-app-card .form-label {
        font-size: 0.875rem;
        font-weight: 500;
        color: #374151;
        margin-bottom: 0.375rem;
    }
    .create-app-card .form-control,
    .create-app-card .form-select {
        border-color: #d1d5db;
        border-radius: 8px;
        padding: 0.55rem 0.75rem;
        font-size: 0.95rem;
    }
    .create-app-card .form-control:focus,
    .create-app-card .form-select:focus {
        border-color: #2563eb;
        box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
    }
    .create-app-card textarea.form-control {
        min-height: 100px;
        resize: vertical;
    }
    .create-form-grid {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 1rem 1.25rem;
    }
    .create-form-full {
        grid-column: 1 / -1;
    }
    .create-app-actions {
        display: flex;
        align-items: center;
        gap: 0.625rem;
        margin-top: 1.5rem;
        padding-top: 1.25rem;
        border-top: 1px solid #edf0f4;
    }
    @media (max-width: 576px) {
        .create-app-card {
            padding: 1.25rem;
        }
        .create-form-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="create-app-wrapper">
    <div class="create-app-card">
        <div class="create-app-header">
            <h1 class="create-app-title">New Loan Application</h1>
            <p class="create-app-subtitle">Submit a loan application for a customer, product, and branch.</p>
        </div>

        <?php if ($success): ?>
            <div class="alert alert-success"><?= htmlspecialchars($success) ?></div>
        <?php endif; ?>
        <?php if ($error): ?>
            <div class="alert alert-danger"><?= htmlspecialchars($error) ?></div>
        <?php endif; ?>

        <form method="post">
            <div class="create-form-grid">
                <div>
                    <label class="form-label" for="application_no">Application No.</label>
                    <input type="text"
                           id="application_no"
                           name="application_no"
                           class="form-control"
                           value="<?= htmlspecialchars($formData['application_no']) ?>"
                           required>
                </div>

                <div>
                    <label class="form-label" for="application_date">Application Date</label>
                    <input type="date"
                           id="application_date"
                           name="application_date"
                           class="form-control"
                           value="<?= htmlspecialchars($formData['application_date']) ?>"
                           required>
                </div>

                <div class="create-form-full">
                    <label class="form-label" for="customer_id">Customer</label>
                    <select id="customer_id" name="customer_id" class="form-select" required>
                        <option value="">-- Select Customer --</option>
                        <?php foreach ($customers as $customer): ?>
                            <?php
                                $cid = (int) $customer['customer_id'];
                                $label = trim(($customer['customer_no'] ?? '') . ' - ' . ($customer['first_name'] ?? '') . ' ' . ($customer['last_name'] ?? ''), ' -');
                            ?>
                            <option value="<?= $cid ?>" <?= $formData['customer_id'] === $cid ? 'selected' : '' ?>>
                                <?= htmlspecialchars($label) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div>
                    <label class="form-label" for="product_id">Loan Product</label>
                    <select id="product_id" name="product_id" class="form-select" required>
                        <option value="">-- Select Product --</option>
                        <?php foreach ($products as $product): ?>
                            <?php
                                $pid = (int) $product['product_id'];
                                $defaultTerm = (int) ($product['term_months'] ?? 0);
                            ?>
                            <option value="<?= $pid ?>" <?= $formData['product_id'] === $pid ? 'selected' : '' ?>>
                                <?= htmlspecialchars((string) $product['product_name']) ?> (<?= $defaultTerm ?> mos)
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div>
                    <label class="form-label" for="branch_id">Branch</label>
                    <select id="branch_id" name="branch_id" class="form-select" required>
                        <option value="">-- Select Branch --</option>
                        <?php foreach ($branches as $branch): ?>
                            <?php $bid = (int) $branch['branch_id']; ?>
                            <option value="<?= $bid ?>" <?= $formData['branch_id'] === $bid ? 'selected' : '' ?>>
                                <?= htmlspecialchars((string) $branch['branch_name']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div class="create-form-full">
                    <label class="form-label" for="requested_amount">Requested Amount</label>
                    <input type="number"
                           step="0.01"
                           min="0.01"
                           id="requested_amount"
                           name="requested_amount"
                           class="form-control"
                           placeholder="0.00"
                           value="<?= htmlspecialchars((string) $formData['requested_amount']) ?>"
                           required>
                </div>

                <div class="create-form-full">
                    <label class="form-label" for="status">Status</label>
                    <select id="status" name="status" class="form-select">
                        <?php foreach (['Pending', 'Under Review', 'Approved', 'Rejected', 'Cancelled'] as $st): ?>
                            <option value="<?= htmlspecialchars($st) ?>" <?= $formData['status'] === $st ? 'selected' : '' ?>>
                                <?= htmlspecialchars($st) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div class="create-form-full">
                    <label class="form-label" for="remarks">Remarks</label>
                    <textarea id="remarks"
                              name="remarks"
                              class="form-control"
                              placeholder="Optional notes or remarks..."><?= htmlspecialchars($formData['remarks']) ?></textarea>
                </div>
            </div>

            <div class="create-app-actions">
                <button type="submit" class="btn btn-primary">Save Application</button>
                <a href="index.php" class="btn btn-secondary">Back</a>
            </div>
        </form>
    </div>
</div>

<?php require __DIR__ . '/../includes/footer.php'; ?>