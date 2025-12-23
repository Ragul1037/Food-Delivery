package com.tap.dio.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;

import com.tap.DAO.User_DAO;
import com.tap.util.DOA_connection;
import com.tapModel.User;

public class UserDAOImpl implements User_DAO {

    private static final String INSERT_USER =
        "INSERT INTO new_table (name, email, password, address, phone, createdDate, lastLoginDate) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?)";

    @Override
    public boolean addUser(User user) {
        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_USER)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getAddress());
            ps.setString(5, user.getPhone());
            ps.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
            ps.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public User getUser(int id) {
        User user = null;
        String sql = "SELECT * FROM new_table WHERE userId=?";

        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User(
                    rs.getInt("userId"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("address"),
                    rs.getString("password"),
                    rs.getString("phone")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }

    @Override
    public void updateUser(User user) {}

    @Override
    public void deletUser(int id) {}

    @Override
    public List<User> getAllUser() {
        return null;
    }

    // ✅ LOGIN METHOD
    public User login(String email, String password) {
        User user = null;
        String sql = "SELECT * FROM new_table WHERE email=? AND password=?";

        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User(
                    rs.getInt("userId"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("address"),
                    rs.getString("password"),
                    rs.getString("phone")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
}
