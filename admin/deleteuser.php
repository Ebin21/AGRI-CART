<?php 
include 'connect.php';
$id=$_GET["id"];
$sql="delete from dietry where id=$id";
if (mysqli_query($con,$sql)) {
	echo "<script>alert('Deleted');window.location='view_diets.php';</script>";
}


 ?>