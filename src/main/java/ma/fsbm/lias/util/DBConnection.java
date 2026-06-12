package ma.fsbm.lias.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Utilitaire de connexion à la base de données MySQL.
 * Modifie DB_USER / DB_PASSWORD selon ta config locale.
 */
public class DBConnection {

    private static final String DB_URL      = "jdbc:mysql://localhost:3306/lias_db?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8";
    private static final String DB_USER     = "root";
    private static final String DB_PASSWORD = "2004Wijdane@";   // ← ton mot de passe MySQL

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Driver MySQL introuvable", e);
        }
    }

    /** Retourne une connexion active (à fermer après utilisation). */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }

    /** Ferme proprement une connexion (null-safe). */
    public static void close(AutoCloseable... resources) {
        for (AutoCloseable r : resources) {
            if (r != null) {
                try { r.close(); } catch (Exception ignored) {}
            }
        }
    }
}