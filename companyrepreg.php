			
<?php $n="COMPANY REPRESENTATIVE register";
include_once'h.php' ?>


		<html >
		<head>
		<title>Agro Seed an Agriculture Category Bootstrap responsive Website Template | Contact :: w3layouts</title>

			<?php require_once'cnt.php'; 
		if   (isset($_POST["sub"])) 
     {
	 $name=$_POST["na"];
	 
	 $email=$_POST["em"];
	
	 $psw=$_POST["pwd"];
	 
	 $adrs=$_POST["adrs"];
	
	 $cname=$_POST["cna"];
	 
	 $phno=$_POST["phno"];
	
	 $sql="INSERT into comprep(uname,umail,upswd,uadrs,cname,pno) values ('$name','$email','$psw','$adrs','$cname','$phno')";
		  			
			     	$res=mysqli_query($con,$sql);
	 $sql="select * from login where uname='$email'";
	 $res=mysqli_query($con,$sql);
	 if (mysqli_num_rows($res)>0) 
	  {
$error="user exist";
	echo "<script type='text/javascript'>alert(<?php echo $error; ?>);</script>";
	  }
	      else
	       {    
		       $sql="insert into login (uname,pswd,utype,status) values ('$email','$psw','user','0')";
	       
		           $res=mysqli_query($con,$sql);

		          if($res)
		        {
			      $uid=$con->insert_id;
			     // $sql="INSERT into ceo(uname,umail,upswd,uadrs,cname,pno) values ('$na','$email','$psw','$adrs','$cna','$phno')";
		  			
			     	$res=mysqli_query($con,$sql);
			 		if($res)
					{
					echo "sucess";
					}
					else
						{
						echo " fail";
						}
                }   
           	}
	    
 
         }
 ?> 
  			</head>
  			<body>
<div class="container">
	<div class="row">
		
		<div class="col-md-3">
			
		</div>

			<div class="col-md-6">

	   		<form action=" " class="form-group" method="POST" >
			<br><br><label>NAME</label> <input class="form-control" type="text" name="na"><br><br>
 			<label>EMAIL</label>    <input class="form-control" type="e-mail" name="em"><br><br>
 	         <label>PASSWORD</label>  <input class="form-control" type="password" name="pwd"><br><br>
 		
 			<label>ADDRESS</label><br> <textarea  class="form-control" name="adrs"> </textarea><br><br>
 			<label>COMPANY NAME</label>   <input class="form-control" type="text" name="cna"><br><br>
 			<label>PHONE-NO</label> <input class="form-control" type="text" name="phno"><br><br>
 			<input  class="btn-primary " type="submit" name="sub" value="REGISTER">
		
	        </form>

</div>
<div class="col-md-3">
</div>		
</div>
	
      		
                
              
              </body>
   
   </html class="form-control">

<?php 
include_once'footer.php' ?>
