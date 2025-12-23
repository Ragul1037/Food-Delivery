package com.tap.servlet;

import java.io.IOException;
import java.util.ArrayList; 
import java.util.List;

import com.tap.dio.impl.RestaurantImplimation;
import com.tapModel.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/home")
public class Homeservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RestaurantImplimation dao = new RestaurantImplimation();
        List<Restaurant> restaurants = dao.getAllRestaurant();

        // ✅ VERY IMPORTANT: NEVER pass null to JSP
        if (restaurants == null) {
            restaurants = new ArrayList<>(); 
        }

        request.setAttribute("restaurants", restaurants);

        RequestDispatcher rd = request.getRequestDispatcher("Home.jsp");
        rd.forward(request, response);
    }
}
