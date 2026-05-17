<?php include 'db.php';

$id=$_GET['id'];
?>
<!DOCTYPE html>
<html>
<head>
<title>Edit Book</title>
</head>
    <body>

        <h2>Edit Book</h2>

            <form method="POST">
                <label>Book Title:</label><br>
                <input type="text" name="book_title" required><br><br>

                <button name="up">Update</button>
            </form>

    </body>
</html>

<?php
if(isset($_POST['up'])){
$title=$_POST['book_title'];
mysqli_query($conn,"UPDATE books SET book_title='$title' WHERE id=$id");
$uid=$_SESSION['uid'];

$user=mysqli_fetch_assoc(mysqli_query($conn,"SELECT * FROM users WHERE id='$uid'"));

$username=$user['name'];

mysqli_query($conn,"
INSERT INTO activity_logs(username,action_performed)
VALUES('$username','Updated a book')
");
header("Location:index.php");
}
?>