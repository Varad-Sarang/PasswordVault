package com.dao;

import java.sql.*;
import com.util.DBConnection;
import com.util.PasswordUtil;

public class UserDAO {

    // =========================
    // REGISTER USER
    // =========================
    public static boolean register(String username, String email, String password) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(username, email, password) VALUES(?,?,?)"
            );
            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, PasswordUtil.encryptPassword(password)); // encrypt password
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // =========================
    // LOGIN USER
    // =========================
    public static int login(String username, String password) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT id, password FROM users WHERE username=?"
            );
            ps.setString(1, username);

            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                String dbPass = rs.getString("password");
                if(dbPass.equals(PasswordUtil.encryptPassword(password))) {
                    return rs.getInt("id");
                }
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return -1; // login failed
    }

    // =========================
    // CHANGE ACCOUNT PASSWORD
    // =========================
    public static boolean changePassword(int uid, String oldPass, String newPass) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT password FROM users WHERE id=?"
            );
            ps.setInt(1, uid);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                String dbPass = rs.getString("password");
                if(dbPass.equals(PasswordUtil.encryptPassword(oldPass))) {
                    PreparedStatement ups = con.prepareStatement(
                        "UPDATE users SET password=? WHERE id=?"
                    );
                    ups.setString(1, PasswordUtil.encryptPassword(newPass));
                    ups.setInt(2, uid);
                    return ups.executeUpdate() > 0;
                }
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}
