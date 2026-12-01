<?php
include("includes/header.php");
include("config/db.php");
include("protected_route.php");

$msg = "";

if (isset($_GET['cancel_id'])) {
    $cancel_id = $_GET['cancel_id'];
    if (mysqli_query($conn, "UPDATE appointments SET status = 'Cancelled' WHERE appointment_id = '$cancel_id'")) {
        $msg = "Appointment cancelled successfully.";
    } else {
        $msg = "Error: " . mysqli_error($conn);
    }
}

if (isset($_POST['update_status'])) {
    $appt_id = $_POST['appt_id'];
    $new_status = $_POST['status'];

    if (mysqli_query($conn, "UPDATE appointments SET status = '$new_status' WHERE appointment_id = '$appt_id'")) {
        $msg = "Appointment status updated.";
    } else {
        $msg = "Error: " . mysqli_error($conn);
    }
}

$appointments_result = mysqli_query($conn, "SELECT a.*, c.client_name, s.service_title, st.stylist_name
                                            FROM appointments a
                                            LEFT JOIN clients c ON a.client_id = c.client_id
                                            LEFT JOIN services s ON a.service_id = s.service_id
                                            LEFT JOIN stylists st ON a.stylist_id = st.stylist_id
                                            ORDER BY a.appointment_date DESC, a.appointment_time DESC");
?>

<div class="container py-5">
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
        <h5 class="mb-0">SCHEDULED APPOINTMENTS</h5>
    </div>

    <?php if ($msg != "") { ?>
        <div class="alert alert-info"><?php echo $msg; ?></div>
    <?php } ?>

    <div class="bg-white p-4 shadow-sm border rounded">
        <div class="table-responsive">
            <table class="table table-bordered align-middle">
                <thead class="table-light">
                    <tr>
                        <th>#</th>
                        <th>CLIENT</th>
                        <th>SERVICE</th>
                        <th>STYLIST</th>
                        <th>DATE</th>
                        <th>TIME</th>
                        <th>STATUS</th>
                        <th>UPDATE</th>
                    </tr>
                </thead>
                <tbody>
                    <?php
                    if ($appointments_result && mysqli_num_rows($appointments_result) > 0) {
                        $count = 1;
                        while ($row = mysqli_fetch_assoc($appointments_result)) {
                            $st = $row['status'] != "" ? $row['status'] : "Confirmed";
                            $stylist_name = $row['stylist_name'] != "" ? $row['stylist_name'] : "Not Assigned";
                            ?>
                            <tr>
                                <td><?php echo $count++; ?></td>
                                <td><?php echo $row['client_name']; ?></td>
                                <td><?php echo $row['service_title']; ?></td>
                                <td><?php echo $stylist_name; ?></td>
                                <td><?php echo $row['appointment_date']; ?></td>
                                <td><?php echo $row['appointment_time']; ?></td>
                                <td><?php echo $st; ?></td>
                                <td>
                                    <form method="POST" action="" class="d-flex flex-wrap gap-2 align-items-center m-0">
                                        <input type="hidden" name="appt_id" value="<?php echo $row['appointment_id']; ?>">
                                        <select name="status" class="form-select form-select-sm" style="width: auto;">
                                            <option value="Confirmed" <?php if ($st == 'Confirmed') echo 'selected'; ?>>Confirmed</option>
                                            <option value="Completed" <?php if ($st == 'Completed') echo 'selected'; ?>>Completed</option>
                                            <option value="Cancelled" <?php if ($st == 'Cancelled') echo 'selected'; ?>>Cancelled</option>
                                        </select>
                                        <button type="submit" name="update_status" class="btn btn-sm btn-primary">SAVE</button>
                                        <?php if ($st != 'Cancelled') { ?>
                                            <a href="stylist_dashboard.php?cancel_id=<?php echo $row['appointment_id']; ?>" class="btn btn-sm btn-outline-danger">Cancel</a>
                                        <?php } ?>
                                    </form>
                                </td>
                            </tr>
                            <?php
                        }
                    } else {
                        echo "<tr><td colspan='8' class='text-center text-muted'>No scheduled appointments found.</td></tr>";
                    }
                    ?>
                </tbody>
            </table>
        </div>
    </div>
</div>

<?php
include("includes/footer.php");
?>