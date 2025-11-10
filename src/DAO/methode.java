package DAO;

import Modele.user;
import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.*;
import java.util.Base64;

public class methode {
    public static user userverifierUser(String username, String password) {
        user user = null;
        String sql = "SELECT * FROM client WHERE user = ? AND passe = ?";

        try (Connection con = DAO.connection.getConnection();
             PreparedStatement statement = con.prepareStatement(sql)) {

            statement.setString(1, username);
            statement.setString(2, password);

            try (ResultSet result = statement.executeQuery()) {
                if (result.next()) {
                    user = new user();
                    user.setId(result.getInt("id")); // Correct column name
                    user.setUser_name(result.getString("nom"));
                    user.setPassword(result.getString("prenom"));
                }
            }
        } catch (SQLException e) {
            System.err.println("SQL Exception: " + e.getMessage());
            e.printStackTrace();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

    public static user ver(String user) throws Exception {

        user a = null;

        String sql = "SELECT * from client WHERE user=?";

        try {
            Connection con = connection.getConnection();
            PreparedStatement statement = con.prepareStatement(sql);
            statement.setString(1, user);

            ResultSet result = statement.executeQuery();

            while (result.next()) {
                a = new user();
                String nom = result.getString("nom");
                String prenom = result.getString("prenom");
                String Email = result.getString("Email");
                String Passe = result.getString("passe");
                Blob blob = result.getBlob("photo");

                InputStream inputStream = blob.getBinaryStream();
                ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
                byte[] buffer = new byte[4096];
                int bytesRead = -1;

                while ((bytesRead = inputStream.read(buffer)) != -1) {
                    outputStream.write(buffer, 0, bytesRead);
                }

                byte[] imageBytes = outputStream.toByteArray();
                String base64Image = Base64.getEncoder().encodeToString(imageBytes);


                inputStream.close();
                outputStream.close();

                a.setNom(nom);
                a.setPrenom(prenom);
                a.setUser_name(Email);
                a.setPassword(Passe);
                a.setBase64Image(base64Image);
            }

        } catch (SQLException | IOException ex) {
            ex.printStackTrace();
            throw ex;
        }

        return a;

    }

    public static user verifierAdmine(String user, String mot) throws SQLException, IOException {
        user a = null;

        String sql = "SELECT * from client WHERE user=? AND passe=?";

        try {
            Connection con = connection.getConnection();
            PreparedStatement statement = con.prepareStatement(sql);
            statement.setString(1, user);
            statement.setString(2, mot);
            ResultSet result = statement.executeQuery();

            while (result.next()) {
                a = new user();
                int id = result.getInt("id");
                String nom = result.getString("nom");
                String prenom = result.getString("prenom");

                Blob blob = result.getBlob("photo");

                InputStream inputStream = blob.getBinaryStream();
                ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
                byte[] buffer = new byte[4096];
                int bytesRead = -1;

                while ((bytesRead = inputStream.read(buffer)) != -1) {
                    outputStream.write(buffer, 0, bytesRead);
                }

                byte[] imageBytes = outputStream.toByteArray();
                String base64Image = Base64.getEncoder().encodeToString(imageBytes);


                inputStream.close();
                outputStream.close();
                a.setId(id);
                a.setNom(nom);
                a.setPrenom(prenom);

                a.setBase64Image(base64Image);
            }

        } catch (SQLException | IOException ex) {
            ex.printStackTrace();
            throw ex;
        }

        return a;
    }

    public static String encrypt(String plainText) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(plainText.getBytes());
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                hexString.append(String.format("%02x", b));
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Erreur de hachage : " + e.getMessage());
        }
    }

    public JSONObject getGridById1(int gridId) throws Exception {
        // Charger le driver JDBC


        try (Connection connection = DAO.connection.getConnection()) {
            String query = "SELECT grid_name, difficulty, grid_data, questions_data FROM crossword_grids WHERE id = ?";
            PreparedStatement statement = connection.prepareStatement(query);
            statement.setInt(1, gridId);
            ResultSet resultSet = statement.executeQuery();

            if (resultSet.next()) {
                // Construire l'objet JSON � partir des donn�es de la base
                JSONObject gridData = new JSONObject();
                gridData.put("gridName", resultSet.getString("grid_name"));
                gridData.put("difficulty", resultSet.getString("difficulty"));
                gridData.put("grid", new JSONArray(resultSet.getString("grid_data")));
                gridData.put("questions", new JSONArray(resultSet.getString("questions_data")));

                return gridData;
            }
        }
        return null; // Retourne null si aucune grille n'est trouv�e
    }

    public static void main(String[] args) {
        /*
         * user a = userverifierUser("tarekmoussaoui22007@gmail.com", "fdsfs"); if (a !=
         * null) { System.out.println("ID utilisateur : " + a.getId()); } else {
         * System.out.println("Utilisateur non trouv� ou identifiants incorrects."); }
         */
        String plainText = "monMotDePasse";
        String hashedText = encrypt(plainText);
        System.out.println("Texte en clair : " + plainText);
        System.out.println("Texte hach� : " + hashedText);
    }

    public JSONObject getGridById(int gridId) throws Exception {
        JSONObject gridData = new JSONObject();

        try (Connection conn = DAO.connection.getConnection()) {
            String sql = "SELECT grid_name, difficulty, grid_data, questions_data FROM crossword_grids WHERE id = ?";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, gridId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        gridData.put("gridName", rs.getString("grid_name"));
                        gridData.put("difficulty", rs.getString("difficulty"));
                        gridData.put("grid", new JSONArray(rs.getString("grid_data")));
                        gridData.put("questions", new JSONArray(rs.getString("questions_data")));
                    }
                }
            }
        }

        return gridData;
    }

    public JSONObject getGridById2(int gridId) throws Exception {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        JSONObject result = new JSONObject();

        try {
            conn = DAO.connection.getConnection(); // M�thode pour obtenir la connexion
            String query = "SELECT * FROM crossword_grids WHERE id = ?";
            stmt = conn.prepareStatement(query);
            stmt.setInt(1, gridId);
            rs = stmt.executeQuery();

            if (rs.next()) {
                result.put("grid_name", rs.getString("grid_name"));
                result.put("difficulty", rs.getString("difficulty"));
                result.put("grid_data", new JSONArray(rs.getString("grid_data")));
                result.put("questions_data", new JSONArray(rs.getString("questions_data")));
            } else {
                throw new Exception("Grille non trouv�e pour l'ID : " + gridId);
            }
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
        return result;
    }
}
