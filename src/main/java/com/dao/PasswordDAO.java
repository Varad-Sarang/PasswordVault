package com.dao;

import java.sql.*;

import com.util.PasswordUtil;
import java.util.*;
import com.util.DBConnection;

public class PasswordDAO {
	
	public static boolean addPassword(int uid, String web, String user, String pass, String cat) {
	    try {
	        Connection con = DBConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(
	            "INSERT INTO passwords(user_id, website, site_username, site_password, category) VALUES(?,?,?,?,?)"
	        );
	        ps.setInt(1, uid);                       // user_id
	        ps.setString(2, web);                    // website
	        ps.setString(3, user);                   // site_username
	        ps.setString(4, PasswordUtil.encryptPassword(pass)); // site_password
	        ps.setString(5, cat);                    // category

	        return ps.executeUpdate() > 0;

	    } catch(Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}



	 	
	public static ResultSet getPasswords(int uid, String sort) throws Exception {

	    // whitelist allowed columns
	    String orderBy = "website";
	    if ("category".equals(sort)) {
	        orderBy = "category";
	    }

	    Connection con = DBConnection.getConnection();
	    String sql = "SELECT * FROM passwords WHERE user_id=? ORDER BY " + orderBy;

	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setInt(1, uid);

	    return ps.executeQuery();
	}


	
    public static boolean deletePassword(int pid) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM passwords WHERE pid=?"
            );
            ps.setInt(1, pid);
            return ps.executeUpdate() > 0;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static ResultSet getPasswordById(int pid) throws Exception {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM passwords WHERE pid=?"
        );
        ps.setInt(1, pid);
        return ps.executeQuery();
    }
    
    public static boolean updatePassword(int pid, String web, String user, String pass, String cat) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE passwords SET website=?, site_username=?, site_password=?, category=? WHERE pid=?"
            );
            ps.setString(1, web);
            ps.setString(2, user);
            ps.setString(3, PasswordUtil.encryptPassword(pass));
            ps.setString(4, cat);
            ps.setInt(5, pid);
            return ps.executeUpdate() > 0;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
