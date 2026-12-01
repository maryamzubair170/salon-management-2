<?php
include("config/db.php");

if (!isset($_SESSION["email"]) || !isset($_SESSION["role"])) {
    echo "<script>
        location.assign('../login.php');
    </script>";
}
?>