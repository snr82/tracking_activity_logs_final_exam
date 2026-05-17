<?php include 'db.php';

if(!isset($_SESSION['uid'])){
header("Location:login.php");
}
?>
<!DOCTYPE html>
<html>
    <head>
    <title>Homepage</title>
    </head>

<body>
    <h2>Book List</h2>
        <a href="add.php">Add Book</a> |
        <a href="activity_logs.php">Activity Logs</a> |
        <a href="logout.php">Logout</a>

        <br><br>

        <form method="GET">
            <input type="text" name="search" placeholder="Search Book">
            <button type="submit">Search</button>
        </form>

        <br>

        <table border="1">
            <tr>
            <th>Book Title</th>
            <th>Added By</th>
            <th>Last Updated</th>
            <th>Action</th>
            </tr>

            <?php
            if(isset($_GET['search'])){
                $search = $_GET['search'];

                $q=mysqli_query($conn,"
                SELECT books.*, users.name 
                FROM books 
                JOIN users ON books.added_by=users.id
                WHERE book_title LIKE '%$search%'
                ");

            } else {

                $q=mysqli_query($conn,"
                SELECT books.*, users.name 
                FROM books 
                JOIN users ON books.added_by=users.id
                ");
            }

            while($r=mysqli_fetch_assoc($q)){
            ?>
            <tr>
            <td><?php echo htmlspecialchars($r['book_title']); ?></td>
            <td><?php echo $r['name']; ?></td>
            <td><?php echo $r['last_updated']; ?></td>
            <td>
            <a href="edit.php?id=<?php echo $r['id']; ?>">Edit</a>
            <a href="delete.php?id=<?php echo $r['id']; ?>">Delete</a>
            </td>
            </tr>
            <?php } ?>
        </table>

    </body>
</html>