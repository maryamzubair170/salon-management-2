<?php
include("includes/header.php");
include("config/db.php");
include("protected_route.php");
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>RECEPTIONIST DASHBOARD  - ELEGANCE SALON</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Josefin+Sans:wght@300;400;600;700&family=Work+Sans:wght@400;500;600&display=swap" rel="stylesheet">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>

<body class="bg-light">
    <!-- Top Dashboard Bar Start -->
    <div class="container-fluid bg-white border-bottom py-3">
        <div class="container d-flex flex-wrap justify-content-between align-items-center gap-2">
        </div>
    </div>
    <!-- Top Dashboard Bar End -->

    <!-- Main Dashboard Content Start -->
    <div class="container py-5">
        <div class="mb-4">
            <h2 class="mb-1">RECEPTIONIST DASHBOARD</h2>
            <p class="text-muted mb-0">Manage daily salon appointments, client records, and billing.</p>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="bg-white border p-4 h-100">
                    <h4 class="mb-2">APPOINTMENTS</h4>
                    <p class="text-muted mb-4">View time slots, book, reschedule, or cancel appointments.</p>
                    <a href="appointments.php" class="btn btn-outline-dark btn-sm">MANAGE APPOINTMENTS</a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="bg-white border p-4 h-100">
                    <h4 class="mb-2">CLIENTS</h4>
                    <p class="text-muted mb-4">Search, add, edit, and view client profiles and history.</p>
                    <a href="clients.php" class="btn btn-outline-dark btn-sm">MANAGE CLIENTS</a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="bg-white border p-4 h-100">
                    <h4 class="mb-2">BILLING & REMINDERS</h4>
                    <p class="text-muted mb-4">Manage payments, invoices, and appointment reminders.</p>
                    <a href="billing.php" class="btn btn-outline-dark btn-sm">MANAGE BILLING & REMINDERS</a>
                </div>
            </div>
        </div>
    </div>
    <!-- Main Dashboard Content End -->

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.1/jquery.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/wow/wow.min.js"></script>
    <script src="js/main.js"></script>
</body>

</html>
<?php
include("includes/footer.php");
?>