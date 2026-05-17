<?php include 'db.php'; ?>
<!DOCTYPE html>
<html>
<head>
<title>Add Book</title>
</head>
    <body>

    <h2>Add Book</h2>

    <form method="POST">
        <label>Book Title:</label><br>
        <input type="text" name="book_title" required><br><br>

        <button name="add">Add</button>
    </form>

    </body>
</html>

<?php
if(isset($_POST['add'])){
$title = htmlspecialchars($_POST['book_title']);
$uid=$_SESSION['uid'];

mysqli_query($conn,"INSERT INTO books(book_title,added_by) VALUES('$title','$uid')");
$user=mysqli_fetch_assoc(mysqli_query($conn,"SELECT * FROM users WHERE id='$uid'"));

$username=$user['name'];

mysqli_query($conn,"
INSERT INTO activity_logs(username,action_performed)
VALUES('$username','Added a new book')
");
header("Location:index.php");
}
?>