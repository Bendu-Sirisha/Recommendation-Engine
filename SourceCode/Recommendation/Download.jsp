<%@ page language="java" contentType="text/html; charset=UTF-8"  pageEncoding="UTF-8"%>
<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.File"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title></title>
</head>
<body>
<%!
byte b[];
%>
<%
String file = request.getParameter("t1");

String path = getServletContext().getRealPath("/")+"/WEB-INF/images/"+file;

FileInputStream fin = new FileInputStream(path);
byte data[] = new byte[fin.available()];
fin.read(data,0,data.length);
fin.close();

response.setHeader("Content-Disposition", "attachment;filename=\"" +file + "\"");
response.setHeader("Content-Type", "application/octet-stream;");
java.io.OutputStream os=response.getOutputStream();
os.write(data,0,data.length);
os.flush();
os.close();
%>
</body>
</html>
	
	
	