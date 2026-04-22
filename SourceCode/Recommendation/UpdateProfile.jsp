<%@page import="java.sql.Connection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="com.DBCon"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Recommendation Engine</title>
<meta http-equiv="content-type" content="text/html; charset=utf-8" />
<link href="style.css" rel="stylesheet" type="text/css" />
<script language="javascript">
function validateEmail(value) {
	if (/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/.test(value)){
		return (true)
	}
	alert("Please enter valid email")
	return (false);
}
	function validate(formObj)
	{
	if(formObj.t1.value.length==0)
	{
	alert("Please Enter Username");
	formObj.t1.focus();
	return false;
	}
	if(formObj.t2.value.length==0)
	{
	alert("Please Enter Password");
	formObj.t2.focus();
	return false;
	}
	if(formObj.t3.value.length==0)
	{
	alert("Please Enter Contact No");
	formObj.t3.focus();
	return false;
	}
	if(isNaN(formObj.t3.value)){
		alert("Contact no  must be numeric");
		formObj.t3.focus();
		return false;
	}
	if(formObj.t3.value.length != 10){
		alert("Contact number must be 10 digits long");
		formObj.t3.focus();
		return false;
	}
	if(formObj.t4.value.length==0)
	{
	alert("Please enter email id");
	formObj.t4.focus();
	return false;
	}
	if(!validateEmail(formObj.t4.value)){
		document.f1.t6.focus();
		return false;
	}
	if(formObj.t5.value.length==0)
	{
	alert("Please Enter Address");
	formObj.t5.focus();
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
            <li><a href="UpdateProfile.jsp">Update Profile</a></li>
            <li><a href="Recommendation.jsp">Get Recommendation</a></li>
           	<li><a href="Logout.jsp">Logout</a></li>
          </ul>
        </div>
        <div class="hbg"><img src="images/header_images.jpg" width="915" height="286" alt="" /></div>
      				<center>
<form name="f1" method="post" action="UpdateProfile" onsubmit="return validate(this);"><br/>
   <h2><b>Update Profile Screen</b></h2>
   
	<%
	String res = request.getParameter("t1");
	if(res != null){
		out.println("<center><font face=verdana color=red>"+res+"</center></font>");
	}%>
						
						<table align="center" width="40" >
						<%
						String user = session.getAttribute("username").toString();
	Connection con = DBCon.getCon();
	Statement stmt = con.createStatement();
	ResultSet rs = stmt.executeQuery("select * from users where username='"+user+"'");
	while(rs.next()){
		user = rs.getString(1);
		String pass = rs.getString(2);
		String contact = rs.getString(3);
		String email = rs.getString(4);
		String address = rs.getString(5);
		%>
			 <tr><td><font size="3" color="black">Username</b></td><td><input type="text" name="t1" style="font-family: Comic Sans MS" size="25" value="<%=user%>" readonly/></td></tr>
         
		  <tr><td><font size="3" color="black">Password</b></td><td><input type="password" name="t2" style="font-family: Comic Sans MS" size="25" value="<%=pass%>"/></td></tr>

		   

		   <tr><td><font size="3" color="black">Contact&nbsp;No</b></td><td><input type="text" name="t3" style="font-family: Comic Sans MS" size="15" value="<%=contact%>"/></td></tr>
		    <tr><td><font size="3" color="black">Email&nbsp;ID</b></td><td><input type="text" name="t4" style="font-family: Comic Sans MS" size="30" value="<%=email%>"/></td></tr>

		   <tr><td><font size="3" color="black">Address</b></td><td><textarea name="t5" style="font-family: Comic Sans MS" rows="6" cols="50" ><%=address%></textarea></td></tr>
         
		 <%}%>
			<tr><td></td><td><input type="submit" value="Update"></td>
			</table>
				</div>	
					
				</div>
				
					
	</body>
</html>