<?php
require_once __DIR__ . '/../config/database.php';

$sql = "SELECT
            l.loan_id,
            l.loan_no,
            l.application_id,
            l.principal_amount,
            l.loan_status,
            ls.schedule_id,
            ls.installment_no,
            ls.due_date,
            ls.principal_due,
            ls.interest_due,
            ls.total_due,
            ls.amount_paid,
            ls.balance,
            ls.status AS schedule_status
        FROM loans l
        INNER JOIN loan_schedules ls
            ON l.loan_id = ls.loan_id
        ORDER BY l.loan_id DESC, ls.installment_no ASC";

$stmt = $pdo->query($sql);
$schedules = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Loan Schedule</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 25px;
            color: #26384a;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 9px;
            text-align: left;
        }
        th {
            background: #2c4054;
            color: white;
        }
        a {
            display: inline-block;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<a href="../index.php">← Back to Dashboard</a>

<h1>Loan Schedule</h1>
<p>List of loan installments and their payment status.</p>

<?php if (!$schedules): ?>
    <p>No loan schedules found.</p>
<?php else: ?>
<table>
    <thead>
        <tr>
            <th>Loan ID</th>
            <th>Installment</th>
            <th>Due Date</th>
            <th>Principal</th>
            <th>Interest</th>
            <th>Total Due</th>
            <th>Amount Paid</th>
            <th>Balance</th>
            <th>Status</th>
        </tr>
    </thead>
    <tbody>
    <?php foreach ($schedules as $row): ?>
        <tr>
            <td><?= (int)$row['loan_id'] ?></td>
            <td><?= (int)$row['installment_no'] ?></td>
            <td><?= htmlspecialchars($row['due_date']) ?></td>
            <td>₱<?= number_format((float)$row['principal_due'], 2) ?></td>
            <td>₱<?= number_format((float)$row['interest_due'], 2) ?></td>
            <td>₱<?= number_format((float)$row['total_due'], 2) ?></td>
            <td>₱<?= number_format((float)$row['amount_paid'], 2) ?></td>
            <td>₱<?= number_format((float)$row['balance'], 2) ?></td>
            <td><?= htmlspecialchars($row['schedule_status']) ?></td>
        </tr>
    <?php endforeach; ?>
    </tbody>
</table>
<?php endif; ?>

</body>
</html>