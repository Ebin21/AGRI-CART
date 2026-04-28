<?php include_once 'header.php'; 
?>

<?php 
	require_once 'connect.php';
	if(isset($_POST['sub']))
	{
		
		$username=$_POST['username'];
		$pass=$_POST['pass'];
		$sql="select * from login where username='$username'and '$password";
		$res=mysqli_query($con,$sql);
		if(mysqli_num_rows($res)>0)
		{
			$row=mysqli_fetch_array($result);
			if($row["type"]=="user")
			{
				session_start();
				$session["userinfo"]=$uname;
				header("location:user/");
			}
			else if($row["type"]=="admin")
			{
			session_start();
			$session["type"]=$uname;
			header("location:admin/");
		    }
        }
		else 
		{
			echo "invalid user";
		}
	}
	
?>

	<div class="container">
		<div class="col-md-2">
		<br><form method="POST">
		USER_NAME:&nbsp&nbsp&nbsp&nbsp&nbsp
		<input type="text" name="username"><br><br>
		PASSWORD:&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp
		<input type="password" name="password"><br><br>
		
		<input type="submit" value="login">
		</form>
	</div></div><br>
	<?php include_once 'footer.php'
	 ?>