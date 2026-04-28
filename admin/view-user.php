<?php

require"cnt.php";
  $n="view user"
;require"h.php"; ?>

<div class="container" style="margin-top: 200px">
	<div class="row">
		<table class="table table-bordered">
			<tr>
				
				<th> USER NAME </th>
				<th> E-MAIL</th>
				<th> ADDRESS</th>
				<th> AADHAR-NO</th>
				<th> PHONE NO </th>
				<th>Delete</th>
				<th>Update</th>
				
			</tr>
			<?php
			$sql="select * from user";
			$res=mysqli_query($con,$sql);
			while($row=mysqli_fetch_array($res))
			{
				?>
				<tr>
					<td><?php echo $row['uname'];?></td>
					<td><?php echo $row['umail'];?></td>
					<td><?php echo $row['uadrs'];?></td>
					<td><?php echo $row['adharno'];?></td>
					<td><?php echo $row['pno'];?></td>
					
					<td><a href="deleteDiet.php?id=<?=$row['id']?>" onclick="return confirm('Do you want to delete?')">Delete</a></td>
					<td><a href="updateuser.php?id=<?=$row['id']?>">Update</a></td>

				</tr>
				<?php
			}
			?>
		</table>
	</div>

</div>
<?php
require"footer.php";
?>