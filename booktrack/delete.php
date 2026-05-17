<?php include 'db.php';

$id=$_GET['id'];
mysqli_query($conn,"DELETE FROM books WHERE id=$id");
$uid=$_SESSION['uid'];

$user=mysqli_fetch_assoc(mysqli_query($conn,"SELECT * FROM users WHERE id='$uid'"));

$username=$user['name'];

mysqli_query($conn,"
INSERT INTO activity_logs(username,action_performed)
VALUES('$username','Deleted a book')
");
header("Location:index.php");
?>