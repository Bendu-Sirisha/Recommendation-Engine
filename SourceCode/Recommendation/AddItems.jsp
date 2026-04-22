<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Recommendation Engine</title>
<meta http-equiv="content-type" content="text/html; charset=utf-8" />
<link href="style.css" rel="stylesheet" type="text/css" />
<script language="javascript">

	function validate(formObj)
	{
	if(formObj.t1.value.length==0)
	{
	alert("Please Enter Item name");
	formObj.t1.focus();
	return false;
	}
	if(formObj.t3.value.length==0)
	{
	alert("Please Enter Description");
	formObj.t3.focus();
	return false;
	}
	if(formObj.t4.value.length==0)
	{
	alert("Please Upload Item Image");
	formObj.t4.focus();
	return false;
	}
	
	formObj.actionUpdateData.value="update";
	return true;
	}
	</script>
	<style>
body {
  background-image: url('images/bg.jpg');
}
</style>
</head>
<body>
<div class="main">
  <div class="main_resize">
    <div class="header">
      <div class="logo">
        <h1><span>Recommendation Engine - Personalized Recommendations for Products, Movies, & Music </span><small></small></h1>
      </div>
    </div>
    <div class="content">
      <div class="content_bg">
        <div class="menu_nav">
         <ul>
            <li><a href="AddItems.jsp">Add Recommended Items</a></li>
            <li><a href="ViewUsers.jsp">View Registered Users</a></li>
           	<li><a href="Logout.jsp">Logout</a></li>
          </ul>
        </div>
        <div class="hbg"><img src="images/header_images.jpg" width="915" height="286" alt="" /></div>
      				<center>
<form name="f1" method="post" action="AddItems" enctype="multipart/form-data" onsubmit="return validate(this);"><br/>
   <h2><b>Add New Recommended Items Screen</b></h2>
   
	<%
	String res = request.getParameter("t1");
	if(res != null){
		out.println("<center><font face=verdana color=red>"+res+"</center></font>");
	}%>
						
						<table align="center" width="40" >
			 <tr><td><font size="3" color="black">Item&nbsp;Name</b></td><td><input type="text" name="t1" style="font-family: Comic Sans MS" size="25"/></td></tr>
         
		  <tr><td><font size="3" color="black">Item&nbsp;Type</b></td><td><select name="t2">
		  <option value="Books">Books</option>
		  <option value="Movies">Movies</option>
		  <option value="Music">Music</option>
		  </select>
		  </td></tr>		   

		   <tr><td><font size="3" color="black">Description</b></td><td><input type="text" name="t3" style="font-family: Comic Sans MS" size="50"/></td></tr>


		    <tr><td><font size="3" color="black">Upload&nbsp;Item</b></td><td><input type="file" name="t4" style="font-family: Comic Sans MS" size="30"/></td></tr>

		  
			<tr><td></td><td><input type="submit" value="Submit"></td>
			</table>
				</div>	
					
				</div>
				
					
	</body>
</html>