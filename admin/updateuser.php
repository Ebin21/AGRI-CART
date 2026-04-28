<?php 
include 'cnt.php';
$id=$_GET["id"];
$sql="select * from user where id=$id";
$res=mysqli_query($con,$sql);
$row=mysqli_fetch_array($res);
if   (isset($_POST["sub"])) 
     {
	 $name=$_POST["na"];
	 $email=$_POST["em"];
	  $psw=$_POST["pwd"];
	 $adrs=$_POST["adrs"];
	 $adhar=$_POST["adno"];
	 $phno=$_POST["phno"];
	 $sql="update user set uname='$name',umail='$em',uadrs='$adrs',adharno='$adno',pno='$phno',upswd='$pwd  where id=$id";
	 $res=mysqli_query($con,$sql);
	}
 ?>
<?php $n="user update" ; include_once'h.php' ?>


	

<div class="container">
	<div class="row">
		
		<div class="col-md-3">
			
	
</div>
			<div class="col-md-6">

	   		<form action=" " class="form-group" method="POST" >
			<br><br><label>NAME</label> <input class="form-control" type="text" name="na" value="<?=$row['uname']?>"><br><br>
 			<label>EMAIL</label>    <input class="form-control" type="e-mail" name="em" value="<?=$row['umail']?>"><br><br>
 			<label>PASSWORD</label>  <input class="form-control" type="password" name="pwd"  value="<?=$row['upswd']?>" ><br><br>
 		    <label>ADDRESS</label><br> <textarea  class="form-control" name="adrs" value="<?=$row['uadrs']?>"></textarea><br><br>
 			<label>AADHAR-NO</label>   <input class="form-control" type="text" name="adno" value="<?=$row['adharno']?>" ><br><br>
 			<label>PHONE-NO</label> <input class="form-control" type="text" name="phno" value="<?=$row['pno']?>"><br><br>
 			<input  class="btn-primary " type="submit" name="sub" value="UPDATE">
		
	        </form>

</div>
</div> 
	
</div>
		
<?php include_once 'footer.php'; ?>