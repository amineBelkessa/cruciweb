package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class connection {

    // Informations de connexion
    private static final String URL = "jdbc:mysql://localhost:3306/cruci_web";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    static {
        try {
            // Chargement du driver JDBC
            Class.forName("com.mysql.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Erreur : Impossible de charger le driver JDBC.");
            e.printStackTrace();
        }
    }

    // Méthode pour obtenir une nouvelle connexion
    public static Connection getConnection() {
        try {
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (SQLException e) {
            System.err.println("Erreur lors de la connexion à la base de données : " + e.getMessage());
            return null; // Retourne null en cas d'échec
        }
    }
}
