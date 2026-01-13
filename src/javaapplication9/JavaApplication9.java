package javaapplication9;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class JavaApplication9 {

    public static void main(String[] args) throws ClassNotFoundException, SQLException {
        // Use the correct driver class name
        Class.forName("com.mysql.cj.jdbc.Driver");  
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_garage", "root", "");  
        Statement stmt = con.createStatement();  
        
        // Your SQL operations here
        
        // Close resources
        stmt.close();
        con.close();
        
        NewJFrame LoginFrame = new NewJFrame();
        LoginFrame.setVisible(true);
        LoginFrame.pack();
        LoginFrame.setLocationRelativeTo(LoginFrame);
    }
}
