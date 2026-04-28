<?php 
	require_once 'cnt.php';
	if(isset($_POST['sub']))
	{
		
		$username=$_POST['em'];
		$pass=$_POST['pass'];
		$sql="select * from login where uname='$username'and pswd='$pass'";
		$res=mysqli_query($con,$sql);
		if(mysqli_num_rows($res)>0)
		{
			$row=mysqli_fetch_array($res);
			if($row["utype"]=="user")
			{
				session_start();
				$session["userinfo"]=$uname;
				header("location:enduser/");
			}
			else if($row["utype"]=="admin")
			{
			session_start();
			$session["userinfo"]=$uname;
			header("location:admin/view-user.php");
		    }
        }
		else 
		{
			echo "invalid user";
		}
	}
	
?>
<?php 
$n="ADMIN login" ;
include_once 'h.php';?>
<!DOCTYPE html>
<html>
</body>
</html>>
<br>
<br>
<br>
<br>
<div class="container">
	<div class="row">
		
		<div class="col-md-3">
			
		</div>

			<div class="col-md-6">

	<form  method="POST" class="form-group"><br><br>

	<label>username</label>
	<input class="form-control" type="text" name="em"><br><br>
	<label>password</label>
	<input class="form-control" type="password" name="pass"><br><br><br>
	<input class="btn-primary " type="submit" name="sub" value="LOGIN">
</form>
</div>
<div class="col-md-3">
</div>		
</div>
<?php include_once 'footer.php';?>
</html>
