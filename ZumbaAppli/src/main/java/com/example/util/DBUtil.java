package com.example.util;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil extends dbhelper{
	
	public static Connection getdbConn() throws SQLException, ClassNotFoundException {
	     Connection con;
		//register the vendor driver
		Class.forName(DRIVER_CLASS);
		con=DriverManager.getConnection(DBURL,USRNAME,PASSWRD);
		return con;
	}

}
