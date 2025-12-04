package servlet;

import dao.ProductDAO;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {
    
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");

        List<Product> productList = productDAO.getAllProducts(); 

        List<Product> productSale = productDAO.getSaleProducts(); 

        request.setAttribute("productList", productList);
        request.setAttribute("productSale", productSale);

        request.getRequestDispatcher("/jsp/home.jsp").forward(request, response);
    }
}