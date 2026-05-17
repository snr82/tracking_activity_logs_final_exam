<?php include 'db.php'; ?>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
    <main>
    <h2>Login</h2>

    <form method="POST">
        <input type="email" name="email" placeholder="email" required><br><br>
        <input type="password" name="password" placeholder="password" required><br><br>
        <button name="log">Login</button>
    </form>

</body>


</html>

<?php
if(isset($_POST['log'])){
$email=$_POST['email'];
$pass=$_POST['password'];

$res=mysqli_query($conn,"SELECT * FROM users WHERE email='$email'");

if(mysqli_num_rows($res) > 0){
    $row=mysqli_fetch_assoc($res);

    if(password_verify($pass,$row['password'])){
        $_SESSION['uid']=$row['id'];
        header("Location:index.php");
    } else {
        echo "Wrong password";
    }
} else {
    echo "User not found";
}

echo "<script>
console.log('Login email: ".$email."');
</script>";

}
?>