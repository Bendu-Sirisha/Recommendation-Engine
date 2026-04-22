package com;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Calendar;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Random;

public class DBCon{
    private static Connection con;
	public static long normal,compress;
public static Connection getCon()throws Exception {
	try{
		Class.forName("com.mysql.jdbc.Driver");
		con = DriverManager.getConnection("jdbc:mysql://localhost/recommendation","root","root");
    }catch(Exception e){
		e.printStackTrace();
	}
	return con;
}

public static String updateProfile(String[] input)throws Exception{
    String msg="Error in registration";
    con = getCon();
	PreparedStatement stat=con.prepareStatement("delete from users where username=?");
	stat.setString(1,input[0]);
	stat.executeUpdate();
	stat=con.prepareStatement("insert into users values(?,?,?,?,?)");
	stat.setString(1,input[0]);
	stat.setString(2,input[1]);
	stat.setString(3,input[2]);
	stat.setString(4,input[3]);
	stat.setString(5,input[4]);
	int i=stat.executeUpdate();
	if(i > 0){
		msg = "success";
	}
	return msg;
}

public static String register(String[] input)throws Exception{
    String msg="Error in registration";
    con = getCon();
	Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select username from users where username='"+input[0]+"'");
    if(rs.next()){
        msg = "Username already exist";
    }else{
		PreparedStatement stat=con.prepareStatement("insert into users values(?,?,?,?,?)");
		stat.setString(1,input[0]);
		stat.setString(2,input[1]);
		stat.setString(3,input[2]);
		stat.setString(4,input[3]);
		stat.setString(5,input[4]);
		int i=stat.executeUpdate();
		if(i > 0){
			msg = "success";
		}
    }
    return msg;
}

public static String userLogin(String input[])throws Exception{
    String msg="invalid login";
	con = getCon();
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery("select username from users where username='"+input[0]+"' and password='"+input[1]+"'");
    if(rs.next()){
	    msg = rs.getString(1);
    }
	rs.close();stmt.close();
    return msg;
}
public static int getRecommend(int start,int end){
	Random rn = new Random();
	int range = end - start + 1;
	return rn.nextInt(range) + start;
}

public static String addItems(String item_name, String item_type, String desc, String file) throws Exception{
	String msg="Error in adding book details";
	int recommend = getRecommend(5, 500);
    con = getCon();
	java.util.Date dd = new java.util.Date();
	java.sql.Date sdate = new java.sql.Date(dd.getTime());
	PreparedStatement stat=con.prepareStatement("insert into additems values(?,?,?,?,?)");
	stat.setString(1,item_name);
	stat.setString(2,item_type);
	stat.setString(3,desc);
	stat.setString(4, file);
	stat.setInt(5, recommend);
	int i=stat.executeUpdate();
	if(i > 0){
		msg = "success";
	}
	return msg;
}

}
