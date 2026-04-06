package com.example.service;

import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import com.example.entity.Batch;
import com.example.util.DBUtil;

public class BatchService {
	
public int insertBatch(Batch batch) throws ClassNotFoundException, SQLException {
		
		Connection con = DBUtil.getdbConn();
		
	       if(con!=null) {
	    	   System.out.println("connected to db");
	       }
	       else {
	    	   System.out.println("failed");
            }
	       
	       //prepare statement
	       String sql="insert into batch( name, slot, time) values(?,?,?)";
	       PreparedStatement ps=con.prepareStatement(sql);
	       
	       ps.setString(1, batch.getName());
	       ps.setString(2, batch.getSlot());
	       ps.setString(3, batch.getTime());
	       
      
	       //insert,update,delete
	       int row=ps.executeUpdate(); //1
	       System.out.println(row +"got inserted for the "+ batch.getName());
	       con.close();
	       return row;
	}

//retrieve

public List<Batch> retrieveBatch() throws ClassNotFoundException, SQLException {

List<Batch> list = new ArrayList<>();
Connection con=DBUtil.getdbConn();

String sql = "select * from batch";
PreparedStatement ps = con.prepareStatement(sql);
ResultSet rs= ps.executeQuery();

while(rs.next()) {
	   Batch batch = new Batch();
	   batch.setMid(rs.getInt("mid"));
	   batch.setName(rs.getString("name"));
	   batch.setSlot(rs.getString("slot"));
	   batch.setTime(rs.getString("time"));
	  
	   
	   list.add(batch);
}

con.close();
return list;
}

//delete

public void deleteBatch(int mid) throws Exception {
    Connection con = DBUtil.getdbConn();
    String sql = "DELETE FROM batch WHERE mid = ?";
    PreparedStatement ps = con.prepareStatement(sql);
    ps.setInt(1, mid);
    ps.executeUpdate();
    con.close();
}

//add
public boolean addBatch(Batch batch) {
    boolean status = false;

    try {
        Connection con = DBUtil.getdbConn();

        String sql = "INSERT INTO batch(name, slot, time) VALUES(?,?,?)";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, batch.getName());
        ps.setString(2, batch.getSlot());
        ps.setString(3, batch.getTime());

        int rows = ps.executeUpdate();

        status = rows > 0;
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }
    return status;
}

public Batch getBatch(int mid) {

    Batch batch = null;

    try {
        Connection con = DBUtil.getdbConn();

        String sql = "SELECT * FROM batch WHERE mid = ?";
        PreparedStatement ps = con.prepareStatement(sql);

        // ✅ THIS IS THE FIX
        ps.setInt(1, mid);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            batch = new Batch();
            batch.setMid(rs.getInt("mid"));
            batch.setName(rs.getString("name"));
            batch.setSlot(rs.getString("slot"));
            batch.setTime(rs.getString("time"));
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return batch;
}

public int updateBatch(Batch batch) throws ClassNotFoundException, SQLException {
	
        Connection con = DBUtil.getdbConn();
        String sql = "UPDATE batch SET name = ?, slot = ?, `time` = ? WHERE mid = ?";
        
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, batch.getName());
        ps.setString(2, batch.getSlot());
        ps.setString(3, batch.getTime());
        ps.setInt(4, batch.getMid());
      
       int row = ps.executeUpdate(); 
	 	con.close();
        return row;
  }
}

