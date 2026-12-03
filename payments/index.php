<?php
require_once __DIR__ . '/../includes/role_guard.php';
requireRole(['Administrator', 'Cashier']);

require_once __DIR__ . '/../config/database.php';

// Get active loans with outstanding balances.
$stmt = $pdo->prepare("
    SELECT loan_id, loan_no, outstanding_balance
    FROM loans
    WHERE loan_status = 'Active'
      AND outstanding_balance > 0
    ORDER BY loan_id DESC
");
$stmt->execute();
$loans = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Get unpaid or partially paid schedules.
$stmt = $pdo->prepare("
    SELECT
        schedule_id,
        loan_id,
        installment_no,
        due_date,
        balance
    FROM loan_schedules
    WHERE balance > 0
      AND status IN ('Pending', 'Partially Paid', 'Overdue')
    ORDER BY loan_id DESC, installment_no ASC
");
$stmt->execute();
$schedules = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Get active payment methods.
$stmt = $pdo->prepare("
    SELECT payment_method_id, method_name
    FROM payment_methods
    WHERE status = 'Active'
    ORDER BY method_name
");
$stmt->execute();
$methods = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Get recent payment history.
$stmt = $pdo->prepare("
    SELECT
        p.payment_id,
        p.receipt_no,
        p.payment_date,
        p.loan_id,
        p.schedule_id,
        p.amount_paid,
        pm.method_name
    FROM payments p
    INNER JOIN payment_methods pm
        ON p.payment_method_id = pm.payment_method_id
    ORDER BY p.payment_id DESC
    LIMIT 20
");
$stmt->execute();
$payments = $stmt->fetchAll(PDO::FETCH_ASSOC);

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Payment Posting</title>

    <style>
        :root {
            --bg-page: #f3f6fa;
            --bg-surface: #ffffff;
            --bg-subtle: #f8fafc;
            --text-primary: #0f172a;
            --text-secondary: #475569;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --border-strong: #cbd5e1;
            --primary: #1d4ed8;
            --primary-hover: #1e40af;
            --primary-ring: rgba(29, 78, 216, 0.14);
            --success-bg: #ecfdf5;
            --success-text: #065f46;
            --success-border: #a7f3d0;
            --error-bg: #fef2f2;
            --error-text: #991b1b;
            --error-border: #fecaca;
            --radius-md: 10px;
            --radius-sm: 7px;
            --shadow-card: 0 4px 18px rgba(15, 23, 42, 0.05);
        }

        * {
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", system-ui, -apple-system, Arial, sans-serif;
            margin: 0;
            padding: 28px 18px;
            color: var(--text-primary);
            background: var(--bg-page);
            line-height: 1.5;
        }

        .container {
            max-width: 1120px;
            margin: 0 auto;
        }

        .top-bar {
            margin-bottom: 14px;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: color 0.15s ease;
        }

        .back-link:hover {
            color: var(--primary);
        }

        .page-header {
            margin-bottom: 22px;
        }

        .page-header h1 {
            margin: 0;
            font-size: 1.75rem;
            font-weight: 700;
            letter-spacing: -0.02em;
            color: var(--text-primary);
        }

        .page-header p {
            margin: 4px 0 0;
            color: var(--text-secondary);
            font-size: 0.95rem;
        }

        .panel {
            background: var(--bg-surface);
            border: 1px solid var(--border-color);
            padding: 24px 26px;
            margin-bottom: 24px;
            border-radius: var(--radius-md);
            box-shadow: var(--shadow-card);
        }

        .panel-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-bottom: 14px;
            margin-bottom: 18px;
            border-bottom: 1px solid var(--border-color);
        }

        .panel-header h2 {
            margin: 0;
            font-size: 1.15rem;
            font-weight: 600;
            color: var(--text-primary);
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 16px 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group-full {
            grid-column: 1 / -1;
        }

        label {
            margin-bottom: 6px;
            font-size: 0.875rem;
            font-weight: 600;
            color: var(--text-primary);
        }

        input,
        select,
        textarea {
            width: 100%;
            padding: 10px 12px;
            font-family: inherit;
            font-size: 0.9375rem;
            color: var(--text-primary);
            background: var(--bg-surface);
            border: 1px solid var(--border-strong);
            border-radius: var(--radius-sm);
            transition: border-color 0.15s ease, box-shadow 0.15s ease;
        }

        input:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px var(--primary-ring);
        }

        textarea {
            min-height: 84px;
            resize: vertical;
        }

        .meta-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: var(--bg-subtle);
            border: 1px solid var(--border-color);
            border-radius: var(--radius-sm);
            padding: 10px 14px;
            font-size: 0.88rem;
            color: var(--text-secondary);
        }

        .meta-bar strong {
            color: var(--text-primary);
        }

        .form-actions {
            margin-top: 22px;
            padding-top: 16px;
            border-top: 1px solid var(--border-color);
            display: flex;
            justify-content: flex-end;
        }

        button[type="submit"] {
            padding: 11px 22px;
            background: var(--primary);
            color: #ffffff;
            font-family: inherit;
            font-size: 0.9375rem;
            font-weight: 600;
            border: 0;
            border-radius: var(--radius-sm);
            cursor: pointer;
            transition: background-color 0.15s ease, transform 0.05s ease;
        }

        button[type="submit"]:hover {
            background: var(--primary-hover);
        }

        button[type="submit"]:active {
            transform: translateY(1px);
        }

        .message {
            padding: 12px 14px;
            border-radius: var(--radius-sm);
            font-size: 0.9rem;
            font-weight: 500;
            margin-bottom: 18px;
            border: 1px solid transparent;
        }

        .success {
            color: var(--success-text);
            background: var(--success-bg);
            border-color: var(--success-border);
        }

        .error {
            color: var(--error-text);
            background: var(--error-bg);
            border-color: var(--error-border);
        }

        .table-wrap {
            overflow-x: auto;
            border: 1px solid var(--border-color);
            border-radius: var(--radius-sm);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: var(--bg-surface);
            font-size: 0.9rem;
        }

        th,
        td {
            padding: 11px 14px;
            text-align: left;
            border-bottom: 1px solid var(--border-color);
            white-space: nowrap;
        }

        th {
            background: var(--bg-subtle);
            color: var(--text-secondary);
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
        }

        tbody tr:nth-child(even) {
            background: #fafbfd;
        }

        tbody tr:hover {
            background: #eff6ff;
        }

        tbody tr:last-child td {
            border-bottom: 0;
        }

        .num-col {
            text-align: right;
            font-variant-numeric: tabular-nums;
        }

        .amount-col {
            text-align: right;
            font-weight: 600;
            font-variant-numeric: tabular-nums;
            color: var(--text-primary);
        }

        .method-badge {
            display: inline-block;
            padding: 3px 9px;
            font-size: 0.8rem;
            font-weight: 600;
            border-radius: 999px;
            background: #eff6ff;
            color: var(--primary);
            border: 1px solid #dbeafe;
        }

        .muted-cell {
            color: var(--text-muted);
        }

        .empty-state {
            text-align: center !important;
            color: var(--text-muted);
            padding: 24px 14px !important;
        }

        @media (max-width: 720px) {
            body {
                padding: 18px 12px;
            }

            .panel {
                padding: 18px 16px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-actions button[type="submit"] {
                width: 100%;
            }
        }
    </style>
</head>

<body>
<div class="container">
    <div class="top-bar">
        <a class="back-link" href="../index.php">← Back to Dashboard</a>
    </div>

    <div class="page-header">
        <h1>Payment Posting</h1>
        <p>Record a payment and review recent payment records.</p>
    </div>

    <div class="panel">
        <div class="panel-header">
            <h2>Post a Payment</h2>
        </div>

        <?php if (isset($_GET['success'])): ?>
            <div class="message success">
                Payment recorded successfully.
            </div>
        <?php endif; ?>

        <?php if (isset($_GET['error'])): ?>
            <div class="message error">
                Payment was not recorded. Please check the details and try again.
            </div>
        <?php endif; ?>

        <form action="process.php" method="POST">
            <div class="form-grid">
                <div class="form-group">
                    <label for="loan_id">Loan</label>
                    <select name="loan_id" id="loan_id" required>
                        <option value="">Select loan</option>

                        <?php foreach ($loans as $loan): ?>
                            <option value="<?= (int)$loan['loan_id'] ?>">
                                <?= htmlspecialchars($loan['loan_no'] ?? '', ENT_QUOTES, 'UTF-8') ?>
                                (Loan ID: <?= (int)$loan['loan_id'] ?>)
                                - Balance: ₱<?= number_format((float)$loan['outstanding_balance'], 2) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div class="form-group">
                    <label for="schedule_id">Installment Schedule</label>
                    <select name="schedule_id" id="schedule_id" required>
                        <option value="">Select schedule</option>

                        <?php foreach ($schedules as $schedule): ?>
                            <option
                                value="<?= (int)$schedule['schedule_id'] ?>"
                                data-loan="<?= (int)$schedule['loan_id'] ?>"
                            >
                                Loan <?= (int)$schedule['loan_id'] ?>
                                - Installment <?= (int)$schedule['installment_no'] ?>
                                - Due <?= htmlspecialchars($schedule['due_date'], ENT_QUOTES, 'UTF-8') ?>
                                - Balance ₱<?= number_format((float)$schedule['balance'], 2) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div class="form-group">
                    <label for="amount_paid">Amount Paid (₱)</label>
                    <input
                        type="number"
                        name="amount_paid"
                        id="amount_paid"
                        min="0.01"
                        step="0.01"
                        placeholder="0.00"
                        required
                    >
                </div>

                <div class="form-group">
                    <label for="payment_method_id">Payment Method</label>
                    <select name="payment_method_id" id="payment_method_id" required>
                        <option value="">Select payment method</option>

                        <?php foreach ($methods as $method): ?>
                            <option value="<?= (int)$method['payment_method_id'] ?>">
                                <?= htmlspecialchars($method['method_name'], ENT_QUOTES, 'UTF-8') ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>

                <div class="form-group">
                    <label for="receipt_no">Receipt Number (optional)</label>
                    <input
                        type="text"
                        name="receipt_no"
                        id="receipt_no"
                        maxlength="30"
                        placeholder="e.g. OR-2026-001"
                    >
                </div>

                <div class="form-group">
                    <label for="reference_no">Reference Number (optional)</label>
                    <input
                        type="text"
                        name="reference_no"
                        id="reference_no"
                        maxlength="50"
                        placeholder="e.g. GCash / bank ref no."
                    >
                </div>

                <div class="form-group form-group-full">
                    <div class="meta-bar">
                        <span><strong>Received By:</strong> <?= htmlspecialchars($_SESSION['username'] ?? 'Logged-in user', ENT_QUOTES, 'UTF-8') ?></span>
                        <span><strong>Role:</strong> <?= htmlspecialchars($_SESSION['role'] ?? '', ENT_QUOTES, 'UTF-8') ?></span>
                    </div>
                </div>

                <div class="form-group form-group-full">
                    <label for="remarks">Remarks (optional)</label>
                    <textarea
                        name="remarks"
                        id="remarks"
                        rows="3"
                        placeholder="Add any additional notes..."
                    ></textarea>
                </div>
            </div>

            <div class="form-actions">
                <button type="submit">Record Payment</button>
            </div>
        </form>
    </div>

    <div class="panel">
        <div class="panel-header">
            <h2>Recent Payments</h2>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                <tr>
                    <th class="num-col">Payment ID</th>
                    <th>Receipt No.</th>
                    <th>Date</th>
                    <th class="num-col">Loan ID</th>
                    <th class="num-col">Schedule ID</th>
                    <th>Method</th>
                    <th class="amount-col">Amount Paid</th>
                </tr>
                </thead>

                <tbody>
                <?php if (!$payments): ?>
                    <tr>
                        <td colspan="7" class="empty-state">No payments recorded yet.</td>
                    </tr>
                <?php else: ?>
                    <?php foreach ($payments as $payment): ?>
                        <tr>
                            <td class="num-col muted-cell"><?= (int)$payment['payment_id'] ?></td>
                            <td>
                                <?php if (!empty($payment['receipt_no'])): ?>
                                    <?= htmlspecialchars($payment['receipt_no'], ENT_QUOTES, 'UTF-8') ?>
                                <?php else: ?>
                                    <span class="muted-cell">—</span>
                                <?php endif; ?>
                            </td>
                            <td><?= htmlspecialchars($payment['payment_date'], ENT_QUOTES, 'UTF-8') ?></td>
                            <td class="num-col"><?= (int)$payment['loan_id'] ?></td>
                            <td class="num-col"><?= (int)$payment['schedule_id'] ?></td>
                            <td><span class="method-badge"><?= htmlspecialchars($payment['method_name'], ENT_QUOTES, 'UTF-8') ?></span></td>
                            <td class="amount-col">₱<?= number_format((float)$payment['amount_paid'], 2) ?></td>
                        </tr>
                    <?php endforeach; ?>
                <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
const loanSelect = document.getElementById('loan_id');
const scheduleSelect = document.getElementById('schedule_id');

function filterSchedules() {
    const loanId = loanSelect.value;

    for (const option of scheduleSelect.options) {
        if (!option.value) {
            option.hidden = false;
            continue;
        }

        option.hidden =
            loanId !== '' && option.dataset.loan !== loanId;
    }

    if (
        scheduleSelect.selectedOptions.length > 0 &&
        scheduleSelect.selectedOptions[0].hidden
    ) {
        scheduleSelect.value = '';
    }
}

loanSelect.addEventListener('change', filterSchedules);
filterSchedules();
</script>
</body>
</html>