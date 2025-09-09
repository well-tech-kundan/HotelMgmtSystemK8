package mysql;

import java.sql.*;

public class TestMysqlStatus {
    public static void main(String[] args) {
        String jdbcURL = "jdbc:mysql://192.168.0.37:3306/hotelchain";
        String dbUser = "dbuser";
        String dbPassword = "password";

        String query = "SELECT id, name  FROM staff";

        try (
                Connection connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
                Statement statement = connection.createStatement();
                ResultSet resultSet = statement.executeQuery(query);
        ) {
            while (resultSet.next()) {
                int id = resultSet.getInt("id");
                String name = resultSet.getString("name");

                System.out.println("ID: " + id + ", Name: " + name );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
