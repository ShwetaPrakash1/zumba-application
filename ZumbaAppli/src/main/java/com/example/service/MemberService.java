package com.example.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.example.entity.Member;
import com.example.util.DBUtil;

import java.sql.Date;


public class MemberService {
	public int insertMember(Member member) throws ClassNotFoundException, SQLException {
		
		Connection con=DBUtil.getdbConn();
	       if(con!=null) {
	    	   System.out.println("connected to db");
	       }
	       else {
	    	   System.out.println("failed");
}
	       
	       //prepare statement
	       String sql="insert into member(name,email,gender,Dob,slot) values(?,?,?,?,?)";
	       PreparedStatement ps=con.prepareStatement(sql);
	       
	      
	       ps.setString(1,member.getName());
	       ps.setString(2, member.getEmail());
	       ps.setString(3, member.getGender());
	       ps.setDate(4, member.getDob());
	       ps.setString(5, member.getSlot());
	       

	      
	       //insert,update,delete
	       int row=ps.executeUpdate(); //1
	       System.out.println(row +"got inserted for the "+ member.getName());
	       con.close();
	       return row;
	}
    //Retrieve all
	
	public List<Member> retrieveMembers() throws ClassNotFoundException, SQLException {

	
	List<Member> list = new ArrayList<>();
	
	try {
    Connection con = DBUtil.getdbConn();
    String sql="select * from member";
    PreparedStatement ps=con.prepareStatement(sql);
    
    ResultSet rs= ps.executeQuery();
    
    while(rs.next()) {
    	   Member member=new Member();
    	   member.setMid(rs.getInt("mid"));
    	   member.setName(rs.getString("name"));
    	   member.setEmail(rs.getString("email"));
    	   member.setGender(rs.getString("gender"));
	       member.setDob(rs.getDate("dob"));
	       member.setSlot(rs.getString("slot"));
 
     	   list.add(member);
    } 
	}catch (Exception e) {
	 //log error
	}
    return list;
    }

//retrieve by Id
	
	public Member getMember(int mid) throws Exception {

	    Member member = null;
	    Connection con = DBUtil.getdbConn();
	    
	    String sql = "SELECT * FROM member WHERE mid = ?";
	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setInt(1, mid);

	    ResultSet rs = ps.executeQuery();

	    if (rs.next()) {
	        member = new Member();
	        member.setMid(rs.getInt("mid"));
	        member.setName(rs.getString("name"));
	        member.setEmail(rs.getString("email"));
	        member.setGender(rs.getString("gender"));
	        member.setDob(rs.getDate("dob"));
	        member.setSlot(rs.getString("slot"));

	    }

	    con.close();
	    return member;
	}
	
	//update
	
	public int updateMember(Member member) throws Exception {

	    Connection con = DBUtil.getdbConn();
	    String sql = "UPDATE member SET name=?, email=?, gender=?, dob=?, slot=? WHERE mid=?";
	    
	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setString(1, member.getName());
	    ps.setString(2, member.getEmail());
	    ps.setString(3, member.getGender());
	    ps.setDate(4, member.getDob());
	    ps.setString(5, member.getSlot());
	    ps.setInt(6, member.getMid());

	    int row = ps.executeUpdate();
	 	con.close();
	    return row;
	}
	
	// delete member
	public int deleteMember(int mid) throws Exception {

	    Connection con = DBUtil.getdbConn();
	    String sql = "DELETE FROM member WHERE mid = ?";

	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setInt(1, mid);

	    int row = ps.executeUpdate();
	    con.close();

	    return row;
	}
	public Member validateUser(String name, String slot) {

	    Member member = null;

	    try {
	        Connection con = DBUtil.getdbConn();
	        String sql = "SELECT * FROM member WHERE name = ? AND slot = ?";
	        PreparedStatement ps = con.prepareStatement(sql);

	        ps.setString(1, name);
	        ps.setString(2, slot);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            member = new Member();
	            member.setMid(rs.getInt("mid"));
	            member.setName(rs.getString("name"));
	            member.setEmail(rs.getString("email"));
	            member.setGender(rs.getString("gender"));
	            member.setDob(rs.getDate("dob"));
	            member.setSlot(rs.getString("slot"));
	        }

	        rs.close();
	        ps.close();
	        con.close();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return member;
	}

	    // 🔹 Helper method (avoids code duplication)
	    private Member mapMember(ResultSet rs) throws Exception {

	        Member member = new Member();
	        member.setMid(rs.getInt("mid"));
	        member.setName(rs.getString("name"));
	        member.setEmail(rs.getString("email"));
	        member.setGender(rs.getString("gender"));
	        member.setDob(rs.getDate("dob"));
	        member.setSlot(rs.getString("slot"));
	        member.setUsername(rs.getString("username"));
	        return member;
	    }
	}
