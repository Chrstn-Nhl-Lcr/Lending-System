<?php
require_once __DIR__ . '/auth.php';

function requireRole(array $allowedRoles): void
{
    $userRole = $_SESSION['role'] ?? '';

    if (!in_array($userRole, $allowedRoles, true)) {
        http_response_code(403);
        exit('Access denied. You do not have permission to open this page.');
    }
}
