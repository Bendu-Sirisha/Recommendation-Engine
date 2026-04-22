package com;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
public class UpdateProfile extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	boolean flag=false;
	PrintWriter out = response.getWriter();
	String user=request.getParameter("t1").trim();
	String pass=request.getParameter("t2").trim();
	String contact=request.getParameter("t3").trim();
	String address=request.getParameter("t4").trim();
	String email=request.getParameter("t5").trim();
	
	try{
		String input[] = {user,pass,contact,address,email};
		String res = DBCon.updateProfile(input);
		if(res.equals("success")){
			RequestDispatcher rd=request.getRequestDispatcher("UserScreen.jsp?t1=Profile updated successfully");
			rd.forward(request, response);
		}else{
			RequestDispatcher rd=request.getRequestDispatcher("UserScreen.jsp?t1=Error in updating profile");
			rd.forward(request, response);
		}
	}catch(Exception e){
		e.printStackTrace();
	}
	}

}
