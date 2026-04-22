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
            <li><a href="UpdateProfile.jsp">Update Profile</a></li>
            <li><a href="Recommendation.jsp">Get Recommendation</a></li>
           	<li><a href="Logout.jsp">Logout</a></li>
          </ul>
        </div>
        <div class="hbg"><img src="images/header_images.jpg" width="915" height="286" alt="" /></div>
		<br/>
		
	<table border="1" align="center" width="100%">
			<tr><th><font size="3" color="black">Item Name</th><th><font size="3" color="black">Item Type</th><th><font size="3" color="black">Description</th><th><font size="3" color="black">Popularity Count</th><th><font size="3" color="black">Download Item</th>
			</tr>
	<%
	String type=request.getParameter("t1");
	Connection con = DBCon.getCon();
	Statement stmt = con.createStatement();
	ResultSet rs = stmt.executeQuery("select * from additems where item_type='"+type+"' order by recommend_count desc");
	while(rs.next()){
		String name = rs.getString(1);
		String types = rs.getString(2);
		String desc = rs.getString(3);
		String file = rs.getString(4);	
		String count = rs.getString(5);
		%>
	<tr><td><font size="3" color="black"><%=name%></td>
	<td><font size="3" color="black"><%=types%></td>
	<td><font size="3" color="black"><%=desc%></td>
	<td><font size="3" color="black"><%=count%></td>
	<td><a href="Download.jsp?t1=<%=file%>"><font size="3" color="black">Click Here to Download</a></td>
	</tr>
		<%}%>
	
	</table>
	</body>
</html>

 
 
  </body>
</html>
