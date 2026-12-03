<?php
require_once __DIR__ . '/../includes/role_guard.php';
requireRole(['Administrator', 'Manager', 'Loan Officer']);

require_once __DIR__ . '/../config/database.php';

// Get pending applications using a prepared statement.
$sql = "
    SELECT
        application_id,
        application_no,
        customer_id,
        product_id,
        requested_amount,
        application_date,
        status,
        purpose
    FROM loan_applications
    WHERE status IN ('Pending', 'Under Review')
    ORDER BY application_date DESC
";

$stmt = $pdo->prepare($sql);
$stmt->execute();
$applications = $stmt->fetchAll(PDO::FETCH_ASSOC);

$role = $_SESSION['role'] ?? '';
$canApproveDecision = in_array($role, ['Administrator', 'Manager'], true);

$loggedInEmployeeId = filter_var(
    $_SESSION['employee_id'] ?? null,
    FILTER_VALIDATE_INT
);

$loggedInUsername = $_SESSION['username'] ?? 'Unknown user';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Loan Approval</title>

    <style>
        :root {
            --bg: #f4f6f9;
            --surface: #ffffff;
            --surface-subtle: #f8fafc;
            --text: #1e293b;
            --muted: #64748b;
            --border: #e2e8f0;
            --primary: #1e3a5f;
            --primary-hover: #2b4f7c;
            --success-bg: #ecfdf5;
            --success-text: #065f46;
            --success-border: #a7f3d0;
            --warn-bg: #fef2f2;
            --warn-text: #991b1b;
            --warn-border: #fecaca;
            --info-bg: #eff6ff;
            --info-text: #1d4ed8;
            --info-border: #bfdbfe;
        }

        * {
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif;
            margin: 0;
            padding: 24px;
            color: var(--text);
            background: var(--bg);
            line-height: 1.45;
        }

        .page-container {
            max-width: 1320px;
            margin: 0 auto;
        }

        .top-bar {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 18px;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
            color: var(--primary);
            font-weight: 600;
            font-size: 0.9rem;
            padding: 6px 12px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 8px;
        }

        .back-link:hover {
            background: var(--surface-subtle);
        }

        .user-meta {
            font-size: 0.9rem;
            color: var(--muted);
            background: var(--surface);
            padding: 6px 14px;
            border: 1px solid var(--border);
            border-radius: 999px;
        }

        .user-meta strong {
            color: var(--text);
        }

        .page-title {
            margin: 0 0 18px;
            font-size: 1.65rem;
            font-weight: 700;
            color: var(--text);
        }

        .alert {
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 16px;
            font-size: 0.92rem;
            border: 1px solid transparent;
        }

        .alert-success {
            background: var(--success-bg);
            color: var(--success-text);
            border-color: var(--success-border);
        }

        .alert-warning {
            background: var(--warn-bg);
            color: var(--warn-text);
            border-color: var(--warn-border);
        }

        .alert-info {
            background: var(--info-bg);
            color: var(--info-text);
            border-color: var(--info-border);
        }

        .card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(15, 23, 42, 0.05);
            overflow: hidden;
        }

        .table-wrap {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.9rem;
        }

        thead th {
            background: var(--primary);
            color: #ffffff;
            font-weight: 600;
            text-align: left;
            padding: 12px 14px;
            white-space: nowrap;
            border-bottom: 1px solid var(--primary);
        }

        tbody td {
            padding: 12px 14px;
            border-bottom: 1px solid var(--border);
            vertical-align: top;
        }

        tbody tr:nth-child(even) {
            background: var(--surface-subtle);
        }

        tbody tr:hover {
            background: #eef4fa;
        }

        .text-end {
            text-align: right;
            white-space: nowrap;
        }

        .text-nowrap {
            white-space: nowrap;
        }

        .badge {
            display: inline-block;
            padding: 3px 9px;
            border-radius: 999px;
            font-size: 0.78rem;
            font-weight: 600;
            background: #fef3c7;
            color: #92400e;
        }

        .decision-form {
            min-width: 230px;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .approver-note {
            font-size: 0.8rem;
            color: var(--muted);
            background: var(--surface-subtle);
            border: 1px solid var(--border);
            border-radius: 6px;
            padding: 6px 8px;
        }

        .field-group {
            display: flex;
            flex-direction: column;
            gap: 3px;
        }

        .field-group label {
            font-size: 0.78rem;
            font-weight: 600;
            color: var(--text);
        }

        .field-group input,
        .field-group select {
            width: 100%;
            padding: 7px 9px;
            font-size: 0.88rem;
            color: var(--text);
            background: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
        }

        .field-group input:focus,
        .field-group select:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(30, 58, 95, 0.12);
        }

        .btn-submit {
            margin-top: 2px;
            padding: 8px 12px;
            background: var(--primary);
            color: #ffffff;
            font-size: 0.88rem;
            font-weight: 600;
            border: 0;
            border-radius: 7px;
            cursor: pointer;
            transition: background 0.15s ease;
        }

        .btn-submit:hover {
            background: var(--primary-hover);
        }

        .readonly-tag {
            display: inline-block;
            font-size: 0.82rem;
            font-weight: 600;
            color: var(--muted);
            background: #f1f5f9;
            border: 1px solid #cbd5e1;
            padding: 5px 10px;
            border-radius: 6px;
        }

        @media (max-width: 640px) {
            body {
                padding: 14px;
            }

            .page-title {
                font-size: 1.35rem;
            }
        }
    </style>
</head>

<body>
<div class="page-container">
    <div class="top-bar">
        <a class="back-link" href="../index.php">← Back to Dashboard</a>
        <div class="user-meta">
            Logged-in user: <strong><?= htmlspecialchars($loggedInUsername, ENT_QUOTES, 'UTF-8') ?></strong>
            <?php if ($role !== ''): ?>
                (<?= htmlspecialchars($role, ENT_QUOTES, 'UTF-8') ?>)
            <?php endif; ?>
        </div>
    </div>

    <h1 class="page-title">Loan Approval</h1>

    <?php if (isset($_GET['success'])): ?>
        <div class="alert alert-success">
            Approval decision saved successfully.
        </div>
    <?php endif; ?>

    <?php if (isset($_GET['error'])): ?>
        <div class="alert alert-warning">
            The request could not be completed. Please check the application and your employee account.
        </div>
    <?php endif; ?>

    <?php if (!$canApproveDecision): ?>
        <div class="alert alert-info">
            You have <strong>Prepare / View</strong> access for Loan Approvals. Final approval decisions are handled by a Manager or Administrator.
        </div>
    <?php endif; ?>

    <?php if (!$loggedInEmployeeId): ?>
        <div class="alert alert-warning">
            Your account is not linked to an employee ID. Please contact the system administrator.
        </div>
    <?php elseif (empty($applications)): ?>
        <div class="alert alert-info">
            There are no pending applications for approval.
        </div>
    <?php else: ?>
        <div class="card">
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Application ID</th>
                            <th>Application No.</th>
                            <th>Customer ID</th>
                            <th>Product ID</th>
                            <th class="text-end">Requested Amount</th>
                            <th class="text-nowrap">Date</th>
                            <th>Status</th>
                            <th>Decision</th>
                        </tr>
                    </thead>

                    <tbody>
                    <?php foreach ($applications as $app): ?>
                        <tr>
                            <td class="text-nowrap"><?= (int)$app['application_id'] ?></td>
                            <td class="text-nowrap">
                                <strong><?= htmlspecialchars((string)($app['application_no'] ?? ''), ENT_QUOTES, 'UTF-8') ?></strong>
                            </td>
                            <td class="text-nowrap"><?= (int)$app['customer_id'] ?></td>
                            <td class="text-nowrap"><?= (int)$app['product_id'] ?></td>
                            <td class="text-end">
                                ₱<?= number_format((float)$app['requested_amount'], 2) ?>
                            </td>
                            <td class="text-nowrap">
                                <?= htmlspecialchars((string)($app['application_date'] ?? ''), ENT_QUOTES, 'UTF-8') ?>
                            </td>
                            <td class="text-nowrap">
                                <span class="badge"><?= htmlspecialchars((string)($app['status'] ?? ''), ENT_QUOTES, 'UTF-8') ?></span>
                            </td>
                            <td>
                                <?php if ($canApproveDecision): ?>
                                    <form class="decision-form" method="POST" action="process.php">
                                        <input
                                            type="hidden"
                                            name="application_id"
                                            value="<?= (int)$app['application_id'] ?>"
                                        >

                                        <div class="approver-note">
                                            Approver: <strong><?= htmlspecialchars($loggedInUsername, ENT_QUOTES, 'UTF-8') ?></strong>
                                        </div>

                                        <div class="field-group">
                                            <label for="decision_<?= (int)$app['application_id'] ?>">Decision</label>
                                            <select id="decision_<?= (int)$app['application_id'] ?>" name="decision" required>
                                                <option value="Approved">Approve</option>
                                                <option value="Rejected">Reject</option>
                                            </select>
                                        </div>

                                        <div class="field-group">
                                            <label for="amount_<?= (int)$app['application_id'] ?>">Approved Amount</label>
                                            <input
                                                id="amount_<?= (int)$app['application_id'] ?>"
                                                type="number"
                                                name="approved_amount"
                                                min="0.01"
                                                max="<?= htmlspecialchars((string)$app['requested_amount'], ENT_QUOTES, 'UTF-8') ?>"
                                                step="0.01"
                                                value="<?= htmlspecialchars((string)$app['requested_amount'], ENT_QUOTES, 'UTF-8') ?>"
                                            >
                                        </div>

                                        <div class="field-group">
                                            <label for="remarks_<?= (int)$app['application_id'] ?>">Remarks</label>
                                            <input
                                                id="remarks_<?= (int)$app['application_id'] ?>"
                                                type="text"
                                                name="remarks"
                                                maxlength="255"
                                                placeholder="Optional remarks"
                                            >
                                        </div>

                                        <button class="btn-submit" type="submit">Save Decision</button>
                                    </form>
                                <?php else: ?>
                                    <span class="readonly-tag">Prepare / View Only</span>
                                <?php endif; ?>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        </div>
    <?php endif; ?>
</div>
</body>
</html>