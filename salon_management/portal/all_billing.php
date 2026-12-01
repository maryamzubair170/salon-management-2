<?php
include("../config/db.php");

if (isset($_POST['update_status'])) {
    $id = $_POST['bill_id'];
    $status = $_POST['status'];
    mysqli_query($conn, "UPDATE billings SET status = '$status' WHERE id = '$id'");
    header("Location: all_billings.php");
    exit();
}

$query = "SELECT * FROM billings ";
$result = mysqli_query($conn, $query);

$total_bills = 0;
$total_amount = 0;

if ($result && mysqli_num_rows($result) > 0) {
    $total_bills = mysqli_num_rows($result);
    while ($row = mysqli_fetch_assoc($result)) {
        $total_amount += $row['service_amount'];
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ALL BILLINGS - ELEGANCE SALON</title>
    <link rel="stylesheet" href="assets/libs/bootstrap/css/bootstrap.min.css">
    <link rel="stylesheet" href="assets/libs/bootstrap-icons/bootstrap-icons.css">
    <link rel="stylesheet" href="assets/css/main.css">
    <style>
        body {
            background-color: #faf8f5;
            color: #2b2623;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .main-content {
            flex: 1;
            padding: 25px;
        }
        .page-title {
            color: #8a6414;
            font-weight: 700;
        }
        .summary-card {
            background: #ffffff;
            border: 1px solid #e6d5a7;
            border-left: 4px solid #c59b27;
            border-radius: 10px;
            padding: 16px 20px;
            box-shadow: 0 2px 8px rgba(197, 155, 39, 0.08);
        }
        .summary-label {
            font-size: 13px;
            color: #6c6258;
            margin-bottom: 4px;
        }
        .summary-value {
            font-size: 22px;
            font-weight: 700;
            color: #8a6414;
        }
        .table-card {
            background: #ffffff;
            border: 1px solid #eadcb5;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.04);
        }
        .table thead th {
            background-color: #f8f2e2;
            color: #6d4f0f;
            border-bottom: 2px solid #d8be75;
            font-weight: 600;
        }
        .badge-paid {
            background-color: #e6f4ea;
            color: #1e7e34;
            border: 1px solid #b7e1c2;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        .badge-pending {
            background-color: #fff6df;
            color: #9a6b00;
            border: 1px solid #f0d58c;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        .btn-gold {
            background-color: #c59b27;
            color: #ffffff;
            border: none;
        }
        .btn-gold:hover {
            background-color: #a67f17;
            color: #ffffff;
        }
    </style>
</head>
<body>
    
    <?php include("includes/header.php"); ?>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="page-title mb-0">ALL BILLINGS</h3>
            <span class="text-muted small">ELEGANCE SALON PORTAL</span>
        </div>

        <div class="row g-3 mb-4">
            <div class="col-md-6">
                <div class="summary-card">
                    <div class="summary-label">TOTAL BILLS</div>
                    <div class="summary-value"><?php echo $total_bills; ?></div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="summary-card">
                    <div class="summary-label">TOTAL BILLING AMOUNT</div>
                    <div class="summary-value">PKR <?php echo number_format($total_amount, 2); ?></div>
                </div>
            </div>
        </div>

        <div class="table-card">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>CLIENT ID</th>
                            <th>CLIENT NAME</th>
                            <th>SERVICE</th>
                            <th>AMOUNT</th>
                            <th>STATUS</th>
                            <th>DATE</th>
                            <th>ACTION</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (count($bills) > 0) { ?>
                            <?php foreach ($bills as $index => $row) { ?>
                                <tr>
                                    <td><?php echo $index + 1; ?></td>
                                    <td><?php echo htmlspecialchars($row['client_id']); ?></td>
                                    <td><?php echo htmlspecialchars($row['client_name']); ?></td>
                                    <td><?php echo htmlspecialchars($row['service_name']); ?></td>
                                    <td>PKR <?php echo number_format($row['service_amount'], 2); ?></td>
                                    <td>
                                        <?php if (strtolower($row['status']) == 'paid') { ?>
                                            <span class="badge-paid">Paid</span>
                                        <?php } else { ?>
                                            <span class="badge-pending"><?php echo htmlspecialchars($row['status']); ?></span>
                                        <?php } ?>
                                    </td>
                                    <td><?php echo htmlspecialchars($row['created_at']); ?></td>
                                    <td>
                                        <form method="POST" action="" class="d-flex gap-1">
                                            <input type="hidden" name="bill_id" value="<?php echo $row['id']; ?>">
                                            <select name="status" class="form-select form-select-sm" style="width: 115px;">
                                                <option value="Pending" <?php if ($row['status'] == 'Pending') echo 'selected'; ?>>PENDING</option>
                                                <option value="Paid" <?php if ($row['status'] == 'Paid') echo 'selected'; ?>>PAID</option>
                                            </select>
                                            <button type="submit" name="update_status" class="btn btn-sm btn-gold">SAVE</button>
                                        </form>
                                    </td>
                                </tr>
                            <?php } ?>
                        <?php } else { ?>
                            <tr>
                                <td colspan="8" class="text-center text-muted py-4">No billing records found.</td>
                            </tr>
                        <?php } ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <?php include("includes/footer.php"); ?>
</body>
</html>