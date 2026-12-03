<?php

require_once __DIR__ . '/../includes/role_guard.php';
requireRole(['Administrator', 'Manager', 'Loan Officer']);

require_once __DIR__ . '/../config/database.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: index.php');
    exit;
}

$applicationId = filter_input(
    INPUT_POST,
    'application_id',
    FILTER_VALIDATE_INT
);

// Get the employee ID from the logged-in user's session.
$employeeId = filter_var(
    $_SESSION['employee_id'] ?? null,
    FILTER_VALIDATE_INT
);

$decision = $_POST['decision'] ?? '';
$remarks = trim($_POST['remarks'] ?? '');

$approvedAmount = filter_input(
    INPUT_POST,
    'approved_amount',
    FILTER_VALIDATE_FLOAT
);

if (
    !$applicationId ||
    !$employeeId ||
    !in_array($decision, ['Approved', 'Rejected'], true)
) {
    header('Location: index.php?error=1');
    exit;
}

try {
    $pdo->beginTransaction();

    // Check the application and lock its record.
    $stmt = $pdo->prepare(
        "SELECT application_id, requested_amount, status
         FROM loan_applications
         WHERE application_id = ?
         FOR UPDATE"
    );

    $stmt->execute([$applicationId]);
    $application = $stmt->fetch(PDO::FETCH_ASSOC);

    if (
        !$application ||
        !in_array(
            $application['status'],
            ['Pending', 'Under Review'],
            true
        )
    ) {
        throw new Exception(
            'Application is unavailable for approval.'
        );
    }

    // Confirm that the logged-in user's employee record is active.
    $employeeStmt = $pdo->prepare(
        "SELECT employee_id
         FROM employees
         WHERE employee_id = ?
           AND status = 'Active'"
    );

    $employeeStmt->execute([$employeeId]);

    if (!$employeeStmt->fetch(PDO::FETCH_ASSOC)) {
        throw new Exception(
            'The logged-in user has no active employee record.'
        );
    }

    // Validate the approved amount.
    if ($decision === 'Approved') {
        if (
            $approvedAmount === false ||
            $approvedAmount === null ||
            $approvedAmount <= 0 ||
            $approvedAmount > (float) $application['requested_amount']
        ) {
            throw new Exception(
                'Enter a valid approved amount.'
            );
        }

        $amountToSave = $approvedAmount;
        $newStatus = 'Approved';

    } else {
        $amountToSave = null;
        $newStatus = 'Rejected';
    }

    // Save the approval decision.
    $insert = $pdo->prepare(
        "INSERT INTO loan_approvals
         (
             application_id,
             employee_id,
             decision,
             approved_amount,
             approval_date,
             remarks
         )
         VALUES (?, ?, ?, ?, CURDATE(), ?)"
    );

    $insert->execute([
        $applicationId,
        $employeeId,
        $decision,
        $amountToSave,
        $remarks !== '' ? $remarks : null
    ]);

    // Update the application status.
    $update = $pdo->prepare(
        "UPDATE loan_applications
        SET status = ?, remarks = ?
        WHERE application_id = ?"
    );

    $update->execute([
        $newStatus,
        $remarks !== '' ? $remarks : null,
        $applicationId
    ]);

    $pdo->commit();

    // Release the approved loan and generate its payment schedule.
    if ($decision === 'Approved') {
        try {
            $releaseStmt = $pdo->prepare("CALL sp_release_approved_loan(?, CURDATE())");
            $releaseStmt->execute([$applicationId]);
            $releaseStmt->closeCursor();
        } catch (Throwable $releaseError) {
            error_log(
                'Loan release error for application ' . $applicationId . ': ' . $releaseError->getMessage()
            );
            header('Location: index.php?error=1');
            exit;
        }
    }

    header('Location: index.php?success=1');
    exit;

} catch (Throwable $e) {

    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }

    error_log(
        'Loan approval error: ' . $e->getMessage()
    );

    header('Location: index.php?error=1');
    exit;
}