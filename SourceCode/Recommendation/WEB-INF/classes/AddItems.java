package com;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.BufferedOutputStream;
import java.io.FileOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.ArrayList;
import java.util.Iterator;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.net.Socket;
public class AddItems extends HttpServlet {
public void doPost(HttpServletRequest request, HttpServletResponse response)	throws ServletException, IOException {
	response.setContentType("text/html");
	byte b[] = null;
	String file="";
	String item_name="";
	String desc="";
	String item_type="";
	PrintWriter out = response.getWriter();
	DiskFileItemFactory factory = new DiskFileItemFactory();
	factory.setSizeThreshold(10*1024*1024);
	factory.setRepository(new File("C:/usr"));
    ServletFileUpload upload = new ServletFileUpload(factory);
	upload.setSizeMax(10*1024*1024);
	List<String> share = new ArrayList<String>();
	try{
		List fileItems = upload.parseRequest(request);
		Iterator itr = fileItems.iterator();
		while(itr.hasNext()) {
			FileItem item = (FileItem) itr.next();
			if(item.isFormField()){
				String name = item.getFieldName();
		        String value = item.getString();
				if(name.equals("t1")){
					item_name = value;					
				}
				if(name.equals("t2")){
					item_type = value;
				}
				if(name.equals("t3")){
					desc = value;
				}
			}else{
				file = item.getName();
				InputStream in=item.getInputStream();
				b = new byte[in.available()];
				in.read(b,0,b.length);
			}
		}
		String path = getServletContext().getRealPath("/")+"/WEB-INF/images/"+file;
		FileOutputStream fout = new FileOutputStream(path);
		fout.write(b, 0, b.length);
		fout.close();
		String msg = DBCon.addItems(item_name, item_type, desc, file);
		if(msg.equals("success")){
			RequestDispatcher rd=request.getRequestDispatcher("AddItems.jsp?t1=Item details saved in Database");
			rd.forward(request, response);
		}
		else{
			response.sendRedirect("AddItems.jsp?t1=Error in adding item details");
		}	

	}catch(Exception e){
		e.printStackTrace();
	}
	}

}
