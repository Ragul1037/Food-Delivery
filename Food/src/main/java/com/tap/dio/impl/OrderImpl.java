package com.tap.dio.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.util.DOA_connection;
import com.tapModel.Order;

public class OrderImpl implements OrderDAO {

    @Override
    public List<Order> getAllOrders() {
        return null;
    }

    @Override
    public Order getOrder(int orderId) {
        return null;
    }

    // ✅ FIXED COLUMN NAME
    private static final String INSERT_ORDER =
        "INSERT INTO orders (userId, restaurantId, orderDate, totalAmount, status, paymentMethod, address) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?)";

    @Override
    public int addOrder(Order order) {

        int orderId = 0;

        try (Connection connection = DOA_connection.getConnection();
             PreparedStatement statement =
                 connection.prepareStatement(INSERT_ORDER, Statement.RETURN_GENERATED_KEYS)) {

            statement.setInt(1, order.getUserId());
            statement.setInt(2, order.getRestaurantId());
            statement.setTimestamp(3, order.getOrderDate());   // ✅ USE MODEL VALUE
            statement.setInt(4, order.getTotalAmount());
            statement.setString(5, order.getStatus());
            statement.setString(6, order.getPaymentMethed());  // ✅ FIXED
            statement.setString(7, order.getAddress());

            statement.executeUpdate();

            ResultSet generatedKeys = statement.getGeneratedKeys();
            if (generatedKeys.next()) {
                orderId = generatedKeys.getInt(1);
            } else {
                throw new SQLException("Creating order failed, no ID obtained.");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orderId;
    }

    @Override
    public void updateOrder(Order order) {
    }

    @Override
    public void deleteOrder(int orderId) {
    }
}
