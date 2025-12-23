package com.tap.dio.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.util.DOA_connection;
import com.tapModel.Restaurant;

public class RestaurantImplimation implements RestaurantDAO {

    @Override
    public Restaurant getRestaurant(int restaurantId) {
        String sql = "SELECT * FROM restaurants WHERE restaurantId=?";
        Restaurant restaurant = null;

        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, restaurantId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                restaurant = new Restaurant(
                        rs.getInt("restaurantId"),
                        rs.getString("restaurantName"),
                        rs.getString("discption"),
                        rs.getString("address"),
                        rs.getString("rating"),
                        rs.getString("etd"),
                        rs.getString("img")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return restaurant;
    }

    @Override
    public void addRestaurant(Restaurant restaurant) {
        String sql = "INSERT INTO restaurants (restaurantName, discption, address, rating, etd, img) VALUES (?,?,?,?,?,?)";

        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, restaurant.getRestaurantName());
            ps.setString(2, restaurant.getDiscption());
            ps.setString(3, restaurant.getAddtess());
            ps.setString(4, restaurant.getRating());
            ps.setString(5, restaurant.getETD());
            ps.setString(6, restaurant.getImg());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateRestaurant(Restaurant restaurant) {
        String sql = "UPDATE restaurants SET restaurantName=?, discption=?, address=?, rating=?, etd=?, img=? WHERE restaurantId=?";

        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, restaurant.getRestaurantName());
            ps.setString(2, restaurant.getDiscption());
            ps.setString(3, restaurant.getAddtess());
            ps.setString(4, restaurant.getRating());
            ps.setString(5, restaurant.getETD());
            ps.setString(6, restaurant.getImg());
            ps.setInt(7, restaurant.getRestaurantId());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deletRestaurant(int restaurantId) {
        String sql = "DELETE FROM restaurants WHERE restaurantId=?";

        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, restaurantId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Restaurant> getAllRestaurant() {
        List<Restaurant> list = new ArrayList<>();
        String sql = "SELECT * FROM restaurants";

        try (Connection con = DOA_connection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Restaurant restaurant = new Restaurant(
                        rs.getInt("restaurantId"),
                        rs.getString("restaurantName"),
                        rs.getString("description"),
                        rs.getString("address"),
                        rs.getString("rating"),
                        rs.getString("etd"),
                        rs.getString("img")
                );
                list.add(restaurant);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
}
