package com.tap.servlet;

import com.tap.DAO.Menu_DAO;
import com.tap.dio.impl.Menu_Impi;
import com.tapModel.Menu;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/Menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int restaurantId =
                Integer.parseInt(request.getParameter("restaurantId"));

        Menu_DAO dao = new Menu_Impi();
        List<Menu> menuList = dao.getMenuByRestaurnt(restaurantId);

        // VERY IMPORTANT
        request.setAttribute("menus", menuList);

        RequestDispatcher rd =
                request.getRequestDispatcher("Menu.jsp");
        rd.forward(request, response);
    }
}
