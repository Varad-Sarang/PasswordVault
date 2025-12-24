package com.dao;

import java.sql.*;
import java.util.*;
import com.util.DBConnection;

public class PasswordDAO {

    public static boolean addPassword(int uid, String web, String user, String pass, String cat) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO passwords(user_id, website, site_username, site_password, category) VALUES(?,?,?,?,?)"
            );
            ps.setInt(1, uid);
            ps.setString(2, web);
            ps.setString(3, user);
            ps.setString(4, pass);
            ps.setString(5, cat);
            return ps.executeUpdate() > 0;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static ResultSet getPasswords(int uid) throws Exception {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM passwords WHERE user_id=?"
        );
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
            ps.setString(3, pass);
            ps.setString(4, cat);
            ps.setInt(5, pid);
            return ps.executeUpdate() > 0;
        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
