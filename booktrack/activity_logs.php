<?php include 'db.php';

if(!isset($_SESSION['uid'])){
header("Location:login.php");
}
?>

<!DOCTYPE html>
<html>
<head>
<title>Activity Logs</title>
</head>
    <body>
        <h2>Activity Logs</h2>
        <a href="index.php">Back</a>

        <table border="1">

            <tr>
            <th>Username</th>
            <th>Action</th>
            <th>Date</th>
            </tr>

            <?php

            $q=mysqli_query($conn,"SELECT * FROM activity_logs ORDER BY id DESC");

            while($r=mysqli_fetch_assoc($q)){
            ?>

            <tr>
            <td><?php echo $r['username']; ?></td>
            <td><?php echo $r['action_performed']; ?></td>
            <td><?php echo $r['created_at']; ?></td>
            </tr>

            <?php } ?>

        </table>

    </body>
</html>