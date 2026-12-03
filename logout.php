
<?php
session_start();

require_once 'config/database.php';

if (isset($_SESSION['user_id'])) {
    try {
        $stmt = $pdo->prepare(
            "INSERT INTO audit_logs
            (table_name, record_id, action_type, new_value, performed_by)
            VALUES
            ('system_users', :record_id, 'LOGOUT', :new_value, :performed_by)"
        );

        $stmt->execute([
            'record_id' => (string) $_SESSION['user_id'],
            'new_value' => json_encode([
                'username' => $_SESSION['username'] ?? ''
            ]),
            'performed_by' => $_SESSION['username'] ?? 'Unknown'
        ]);
    } catch (PDOException $e) {
        error_log('Logout audit failed: ' . $e->getMessage());
    }
}

$_SESSION = [];
session_destroy();

header('Location: login.php');
exit;
