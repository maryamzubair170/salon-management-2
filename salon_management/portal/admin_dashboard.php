<?php
include("includes/header.php");


$required_role = "admin";

$select_appt = "SELECT * FROM appointments";
$execute_appt = mysqli_query($conn, $select_appt);
$count_appt = mysqli_num_rows($execute_appt);

$select_clients = "SELECT * FROM clients";
$execute_clients = mysqli_query($conn, $select_clients);
$count_clients = mysqli_num_rows($execute_clients);


$select_users = "SELECT * FROM users";
$execute_users = mysqli_query($conn, $select_users);
$count_users = mysqli_num_rows($execute_users);

$select_inventory = "SELECT * FROM inventory";
$execute_inventory = mysqli_query($conn, $select_inventory);
$count_inventory = mysqli_num_rows($execute_inventory);

?>
<!-- Main Content Area -->
<div class="main-panel">
    <div class="content-wrapper">

        <div class="page-header">
            <h3 class="page-title">Dashboard</h3>
            <p class="text-muted">Any way to manage your salon with simplicity.</p>
        </div>

        <!-- Top Summary Cards -->
        <div class="row">
            <div class="col-md-3 grid-margin stretch-card">
                <div class="card">
                    <div class="card-body">
                        <h6 class="card-title">Total Appointments</h6>
                        <h3><?php echo $count_appt; ?></h3>
                        <p class="text-muted">Booked salon appointments</p>
                    </div>
                </div>
            </div>

            <div class="col-md-3 grid-margin stretch-card">
                <div class="card">
                    <div class="card-body">
                        <h6 class="card-title">Total Clients</h6>
                        <h3><?php echo $count_clients; ?></h3>
                        <p class="text-muted">Registered salon clients</p>
                    </div>
                </div>
            </div>

            <div class="col-md-3 grid-margin stretch-card">
                <div class="card">
                    <div class="card-body">
                        <h6 class="card-title">Users & Staff</h6>
                        <h3><?php echo $count_users; ?></h3>
                        <p class="text-muted">Admin, Receptionist & Stylists</p>
                    </div>
                </div>
            </div>

            <div class="col-md-3 grid-margin stretch-card">
                <div class="card">
                    <div class="card-body">
                        <h6 class="card-title">Inventory Items</h6>
                        <h3><?php echo $count_inventory; ?></h3>
                        <p class="text-muted">Salon products & supplies</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Middle Spark-style Cards Row -->
        <div class="row">
            <div class="col-md-6 grid-margin stretch-card">
                <div class="card">
                    <div class="card-body">
                        <h4 class="card-title">Elegance Salon Overview</h4>
                        <p class="text-muted">Manage stock & inventory, user accounts, appointments, and billing from
                            one place.</p>
                        <div class="mt-3">
                            <a href="inventory.php" class="btn btn-primary mr-2">Manage Inventory</a>
                            <a href="staff.php" class="btn btn-outline-secondary">Manage Staff</a>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-6 grid-margin stretch-card">
                <div class="card">
                    <div class="card-body">
                        <h4 class="card-title">Quick Admin Actions</h4>
                        <ul class="list-arrow">
                            <li><a href="../../appointments.php">View & Book Appointments</a></li>
                            <li><a href="../../clients.php">Manage Client Records</a></li>
                            <li><a href="../../billing.php">Check Billing & Invoices</a></li>
                            <li><a href="../../logout.php">Logout from Admin Panel</a></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>

    </div>

    <?php
    include("includes/footer.php");
    ?>