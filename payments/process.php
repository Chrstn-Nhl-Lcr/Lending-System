
<?php
require_once __DIR__ . '/../includes/role_guard.php';
requireRole(['Administrator', 'Cashier']);

require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    exit('Invalid request.');
}

$loanId = (int)($_POST['loan_id'] ?? 0);
$scheduleId = (int)($_POST['schedule_id'] ?? 0);
$paymentMethodId = (int)($_POST['payment_method_id'] ?? 0);

// Get the employee ID from the logged-in user's session.
$receivedBy = (int)($_SESSION['employee_id'] ?? 0);

$amount = round((float)($_POST['amount_paid'] ?? 0), 2);
$referenceNo = trim($_POST['reference_no'] ?? '');
$receiptInput = trim($_POST['receipt_no'] ?? '');
$remarks = trim($_POST['remarks'] ?? '');

if (
    $loanId <= 0 ||
    $scheduleId <= 0 ||
    $paymentMethodId <= 0 ||
    $receivedBy <= 0
) {
    exit('Please select valid payment details.');
}

if ($amount <= 0) {
    exit('Payment amount must be greater than zero.');
}

try {
    $pdo->beginTransaction();

    // Lock the loan and selected schedule during payment.
    $stmt = $pdo->prepare("
        SELECT
            ls.schedule_id,
            ls.loan_id,
            ls.balance,
            ls.amount_paid,
            ls.status AS schedule_status,
            ls.due_date,
            l.outstanding_balance,
            l.loan_status
        FROM loan_schedules ls
        JOIN loans l ON l.loan_id = ls.loan_id
        WHERE ls.schedule_id = ? AND ls.loan_id = ?
        FOR UPDATE
    ");

    $stmt->execute([$scheduleId, $loanId]);
    $row = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$row) {
        throw new RuntimeException('Loan schedule not found.');
    }

    if ($row['loan_status'] !== 'Active') {
        throw new RuntimeException(
            'Only active loans can receive payments.'
        );
    }

    $scheduleBalance = round((float)$row['balance'], 2);
    $loanBalance = round((float)$row['outstanding_balance'], 2);

    if ($scheduleBalance <= 0) {
        throw new RuntimeException(
            'This installment is already fully paid.'
        );
    }

    if ($amount > $scheduleBalance) {
        throw new RuntimeException(
            'Payment cannot exceed the selected installment balance.'
        );
    }

    if ($amount > $loanBalance) {
        throw new RuntimeException(
            'Payment cannot exceed the loan outstanding balance.'
        );
    }

    // Validate that the payment method is active.
    $method = $pdo->prepare("
        SELECT payment_method_id
        FROM payment_methods
        WHERE payment_method_id = ? AND status = 'Active'
    ");

    $method->execute([$paymentMethodId]);

    if (!$method->fetch()) {
        throw new RuntimeException(
            'Please select an active payment method.'
        );
    }

    // Validate that the logged-in employee is active.
    $employee = $pdo->prepare("
        SELECT employee_id
        FROM employees
        WHERE employee_id = ? AND status = 'Active'
    ");

    $employee->execute([$receivedBy]);

    if (!$employee->fetch()) {
        throw new RuntimeException(
            'The logged-in user is not linked to an active employee.'
        );
    }

    // Generate a receipt number if none was provided.
    $receiptNo = $receiptInput !== ''
        ? $receiptInput
        : 'OR-' . date('YmdHis') . '-' . random_int(100, 999);

    $paymentRemarks = $remarks !== ''
        ? $remarks
        : 'Payment posted through web system';

    // Save the payment record using a prepared statement.
    $insert = $pdo->prepare("
        INSERT INTO payments
        (
            loan_id,
            schedule_id,
            payment_method_id,
            receipt_no,
            payment_date,
            amount_paid,
            received_by,
            reference_no,
            remarks
        )
        VALUES (?, ?, ?, ?, NOW(), ?, ?, ?, ?)
    ");

    $insert->execute([
        $loanId,
        $scheduleId,
        $paymentMethodId,
        $receiptNo,
        $amount,
        $receivedBy,
        $referenceNo !== '' ? $referenceNo : null,
        $paymentRemarks
    ]);

    // Update the selected installment.
    $newScheduleBalance = max(
        0,
        round($scheduleBalance - $amount, 2)
    );

    $newSchedulePaid = round(
        (float)$row['amount_paid'] + $amount,
        2
    );

    if ($newScheduleBalance <= 0) {
        $scheduleStatus = 'Paid';
    } elseif (
        strtotime($row['due_date']) < strtotime(date('Y-m-d'))
    ) {
        $scheduleStatus = 'Overdue';
    } else {
        $scheduleStatus = 'Partially Paid';
    }

    $updateSchedule = $pdo->prepare("
        UPDATE loan_schedules
        SET amount_paid = ?, balance = ?, status = ?
        WHERE schedule_id = ? AND loan_id = ?
    ");

    $updateSchedule->execute([
        $newSchedulePaid,
        $newScheduleBalance,
        $scheduleStatus,
        $scheduleId,
        $loanId
    ]);

    // Update the loan's remaining balance and status.
    $newLoanBalance = max(
        0,
        round($loanBalance - $amount, 2)
    );

    $loanStatus = $newLoanBalance <= 0
        ? 'Fully Paid'
        : 'Active';

    $updateLoan = $pdo->prepare("
        UPDATE loans
        SET outstanding_balance = ?, loan_status = ?
        WHERE loan_id = ?
    ");

    $updateLoan->execute([
        $newLoanBalance,
        $loanStatus,
        $loanId
    ]);

    // Save all changes together.
    $pdo->commit();

    echo '<h3>Payment posted successfully!</h3>';
    echo '<p>Receipt No.: ' .
        htmlspecialchars($receiptNo, ENT_QUOTES, 'UTF-8') .
        '</p>';
    echo '<p>Amount Paid: ₱' .
        number_format($amount, 2) .
        '</p>';
    echo '<p><a href="index.php">Back to Payment Posting</a></p>';

} catch (Throwable $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    error_log('Payment processing error: ' . $e->getMessage());

    http_response_code(400);

    echo '<h3>Payment was not saved.</h3>';
    echo '<p>' .
        htmlspecialchars(
            $e->getMessage(),
            ENT_QUOTES,
            'UTF-8'
        ) .
        '</p>';
    echo '<p><a href="index.php">Back to Payment Posting</a></p>';
}
