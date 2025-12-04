package dao;

import data.DBConnect;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Product;

public class ProductDAO {

    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Products ORDER BY id DESC"; 
        
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getBigDecimal("price"));
                p.setStock(rs.getInt("stock"));
                p.setImage(rs.getString("image"));
                p.setCategoryId(rs.getInt("category_id"));

                Float discount = rs.getObject("discount_percentag", Float.class);
                p.setDiscountPercentag(discount);

                list.add(p);
            }
        } catch (SQLException e) {
            System.err.println("Lỗi truy vấn CSDL: " + e.getMessage());
        }
        return list;
    }

    public List<Product> getSaleProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Products WHERE discount_percentag IS NOT NULL AND discount_percentag > 0 ORDER BY discount_percentag DESC"; 
        
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getBigDecimal("price"));
                p.setStock(rs.getInt("stock"));
                p.setImage(rs.getString("image"));
                p.setCategoryId(rs.getInt("category_id"));
                
                Float discount = rs.getObject("discount_percentag", Float.class);
                p.setDiscountPercentag(discount);

                list.add(p);
            }
        } catch (SQLException e) {
            System.err.println("Lỗi truy vấn CSDL (Sale): " + e.getMessage());
        }
        return list;
    }
}