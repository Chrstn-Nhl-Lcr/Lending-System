
<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

require_once __DIR__ . '/config/database.php';

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    if ($username === '' || $password === '') {
        $error = 'Please enter your username and password.';
    } else {
        $sql = "SELECT
                    user_id,
                    employee_id,
                    username,
                    password_hash,
                    `ROLE`,
                    status
                FROM system_users
                WHERE username = :username
                LIMIT 1";

        $stmt = $pdo->prepare($sql);
        $stmt->execute(['username' => $username]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if (
            $user &&
            $user['status'] === 'Active' &&
            password_verify($password, $user['password_hash'])
        ) {
            session_regenerate_id(true);

            $_SESSION['user_id'] = $user['user_id'];
            $_SESSION['employee_id'] = $user['employee_id'];
            $_SESSION['username'] = $user['username'];
            $_SESSION['role'] = $user['ROLE'];

            // Record successful login in the audit log.
            try {
                $audit = $pdo->prepare(
                    "INSERT INTO audit_logs
                    (
                        table_name,
                        record_id,
                        action_type,
                        new_value,
                        performed_by
                    )
                    VALUES
                    (
                        'system_users',
                        :record_id,
                        'LOGIN',
                        :new_value,
                        :performed_by
                    )"
                );

                $audit->execute([
                    'record_id' => (string) $user['user_id'],
                    'new_value' => json_encode([
                        'username' => $user['username']
                    ]),
                    'performed_by' => $user['username']
                ]);
            } catch (PDOException $e) {
                error_log(
                    'Login audit failed: ' . $e->getMessage()
                );
            }

            header('Location: index.php');
            exit;
        } else {
            $error = 'Invalid username or password, or your account is inactive.';
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Lending Management System</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #eef2f7;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .login-box {
            background: white;
            width: 360px;
            max-width: 92%;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #243b64;
            margin-top: 0;
        }

        label {
            display: block;
            margin-top: 15px;
            margin-bottom: 6px;
        }

        input {
            width: 100%;
            padding: 11px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 22px;
            background: #2864dc;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #174bb0;
        }

        .error {
            background: #ffe8e8;
            color: #a00000;
            padding: 10px;
            border-radius: 6px;
        }
    </style>
</head>

<body>
    <div class="login-box">
        <h2>Lending System Login</h2>

        <?php if ($error !== ''): ?>
            <p class="error">
                <?= htmlspecialchars($error, ENT_QUOTES, 'UTF-8') ?>
            </p>
        <?php endif; ?>

        <form method="POST" action="login.php">
            <label for="username">Username</label>
            <input
                type="text"
                id="username"
                name="username"
                required
                autocomplete="username"
            >

            <label for="password">Password</label>
            <input
                type="password"
                id="password"
                name="password"
                required
                autocomplete="current-password"
            >

            <button type="submit">Login</button>
        </form>
    </div>
</body>
</html>
