package com;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
public class UserLogin extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	HttpSession session=request.getSession();
	PrintWriter out = response.getWriter();
	String user=request.getParameter("t1");
	String pass=request.getParameter("t2");
	
	try{
		String input[] = {user,pass};
		String msg = DBCon.userLogin(input);
		if(!msg.equals("invalid login")){
			session.setAttribute("username",user);
			RequestDispatcher rd=request.getRequestDispatcher("UserScreen.jsp?t1=Welcome "+user);
			rd.forward(request, response);			
		} else{
			RequestDispatcher rd=request.getRequestDispatcher("UserLogin.jsp?t1=Welcome "+user);
			rd.forward(request, response);	
		}
		
	}catch(Exception e){
		e.printStackTrace();
	}
}

}
