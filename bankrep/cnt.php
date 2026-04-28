<?php	
$srv="localhost";
$usr="root";
$pswd="";
$udb="ac";
$con=mysqli_connect($srv,$usr,$pswd,$udb);
if ($con) {
	echo "";
	}	
else
{
	echo "failure";
}
?>