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
		<br/>
		
	<table border="1" align="center" width="100%">
			<tr><th><font size="3" color="black">Username</th><th><font size="3" color="black">Password</th><th><font size="3" color="black">Contact No</th><th><font size="3" color="black">Email ID</th><th><font size="3" color="black">Address</th>
			</tr>
	<%
	Connection con = DBCon.getCon();
	Statement stmt = con.createStatement();
	ResultSet rs = stmt.executeQuery("select * from users");
	while(rs.next()){
		String user = rs.getString(1);
		String pass = rs.getString(2);
		String contact = rs.getString(3);
		String email = rs.getString(4);
		String address = rs.getString(5);
		%>
	<tr><td><font size="3" color="black"><%=user%></td>
	<td><font size="3" color="black"><%=pass%></td>
	<td><font size="3" color="black"><%=contact%></td>
	<td><font size="3" color="black"><%=email%></td>
	<td><font size="3" color="black"><%=address%></td>
	</tr>
		<%}%>
	
	</table>
	</body>
</html>

 
 
  </body>
</html>
