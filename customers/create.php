<?php

require_once __DIR__ . '/../includes/role_guard.php';
requireRole(['Administrator', 'Loan Officer']);

require_once __DIR__ . '/../config/database.php';

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $customer_no = $_POST["customer_no"];
    $first_name = $_POST["first_name"];
    $last_name = $_POST["last_name"];
    $birth_date = $_POST["birth_date"];
    $gender = $_POST["gender"];
    $civil_status = $_POST["civil_status"];
    $contact_number = $_POST["contact_number"];
    $email = $_POST["email"];
    $occupation = $_POST["occupation"];
    $monthly_income = $_POST["monthly_income"];
    $registration_date = date("Y-m-d");
    $status = "Active";

    $sql = "INSERT INTO customers
            (
                customer_no,
                first_name,
                last_name,
                birth_date,
                gender,
                civil_status,
                contact_number,
                email,
                occupation,
                monthly_income,
                registration_date,
                status
            )
            VALUES
            (
                :customer_no,
                :first_name,
                :last_name,
                :birth_date,
                :gender,
                :civil_status,
                :contact_number,
                :email,
                :occupation,
                :monthly_income,
                :registration_date,
                :status
            )";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        ":customer_no" => $customer_no,
        ":first_name" => $first_name,
        ":last_name" => $last_name,
        ":birth_date" => $birth_date,
        ":gender" => $gender,
        ":civil_status" => $civil_status,
        ":contact_number" => $contact_number,
        ":email" => $email,
        ":occupation" => $occupation,
        ":monthly_income" => $monthly_income,
        ":registration_date" => $registration_date,
        ":status" => $status
    ]);

    $message = "Customer added successfully.";
}

require_once __DIR__ . '/../includes/header.php';

?>

<style>
    .customer-form-wrapper {
        max-width: 720px;
        margin: 24px auto;
        padding: 0 16px;
        font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
    }

    .customer-form-title {
        margin: 0 0 16px;
        font-size: 1.5rem;
        font-weight: 600;
        color: #1f2937;
    }

    .customer-alert {
        background-color: #ecfdf5;
        color: #065f46;
        border: 1px solid #a7f3d0;
        border-radius: 8px;
        padding: 12px 16px;
        margin-bottom: 16px;
    }

    .customer-alert p {
        margin: 0;
        font-size: 0.95rem;
        font-weight: 500;
    }

    .customer-form-card {
        background-color: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 10px;
        padding: 24px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
    }

    .customer-form-card form {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 16px 20px;
    }

    .customer-form-card label {
        display: block;
        margin-bottom: 6px;
        font-size: 0.875rem;
        font-weight: 500;
        color: #374151;
    }

    .customer-form-card input,
    .customer-form-card select {
        width: 100%;
        box-sizing: border-box;
        padding: 10px 12px;
        font-size: 0.95rem;
        color: #111827;
        background-color: #ffffff;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }

    .customer-form-card input:focus,
    .customer-form-card select:focus {
        outline: none;
        border-color: #2563eb;
        box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
    }

    .customer-form-card button[type="submit"] {
        grid-column: 1 / -1;
        justify-self: end;
        margin-top: 8px;
        padding: 10px 22px;
        font-size: 0.95rem;
        font-weight: 500;
        color: #ffffff;
        background-color: #2563eb;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: background-color 0.15s ease;
    }

    .customer-form-card button[type="submit"]:hover {
        background-color: #1d4ed8;
    }

    @media (max-width: 640px) {
        .customer-form-card {
            padding: 18px;
        }

        .customer-form-card form {
            grid-template-columns: 1fr;
            gap: 14px;
        }

        .customer-form-card button[type="submit"] {
            width: 100%;
            justify-self: stretch;
        }
    }
</style>

<div class="customer-form-wrapper">
    <h1 class="customer-form-title">Add Customer</h1>

    <?php if ($message != ""): ?>

    <div class="card customer-alert">
        <p><?php echo htmlspecialchars($message, ENT_QUOTES, 'UTF-8'); ?></p>
    </div>

    <?php endif; ?>

    <div class="card customer-form-card">

    <form method="POST">

        <div>
            <label>Customer Number</label>
            <input type="text" name="customer_no" required>
        </div>

        <div>
            <label>First Name</label>
            <input type="text" name="first_name" required>
        </div>

        <div>
            <label>Last Name</label>
            <input type="text" name="last_name" required>
        </div>

        <div>
            <label>Birth Date</label>
            <input type="date" name="birth_date" required>
        </div>

        <div>
            <label>Gender</label>
            <select name="gender" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
            </select>
        </div>

        <div>
            <label>Civil Status</label>
            <select name="civil_status" required>
                <option value="">Select Status</option>
                <option value="Single">Single</option>
                <option value="Married">Married</option>
                <option value="Widowed">Widowed</option>
                <option value="Separated">Separated</option>
            </select>
        </div>

        <div>
            <label>Contact Number</label>
            <input type="text" name="contact_number" required>
        </div>

        <div>
            <label>Email</label>
            <input type="email" name="email">
        </div>

        <div>
            <label>Occupation</label>
            <input type="text" name="occupation">
        </div>

        <div>
            <label>Monthly Income</label>
            <input type="number" step="0.01" name="monthly_income" required>
        </div>

        <button type="submit">
            Add Customer
        </button>

    </form>

    </div>
</div>

<?php
require_once __DIR__ . '/../includes/footer.php';
?>