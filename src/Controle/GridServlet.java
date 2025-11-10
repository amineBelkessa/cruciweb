package Controle;

import org.json.JSONArray;
import org.json.JSONObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/GridServlet")
public class GridServlet extends HttpServlet {


    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        try (BufferedReader reader = request.getReader()) {
            StringBuilder jsonBuilder = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                jsonBuilder.append(line);
            }

            JSONObject jsonRequest = new JSONObject(jsonBuilder.toString());
            String gridName = jsonRequest.getString("gridName");
            String difficulty = jsonRequest.getString("difficulty");
            System.out.println("********************" + difficulty + "**************");
            JSONArray gridData = jsonRequest.getJSONArray("grid");
            JSONArray questionsData = jsonRequest.getJSONArray("questions");
            System.out.println("Données des questions : " + questionsData.toString());

            saveGridToDatabase(gridName, difficulty, gridData.toString(), questionsData.toString());

            JSONObject jsonResponse = new JSONObject();
            jsonResponse.put("message", "Grille enregistrée avec succès !");
            out.print(jsonResponse.toString());
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            JSONObject errorResponse = new JSONObject();
            errorResponse.put("message", "Erreur lors de l'enregistrement de la grille.");
            out.print(errorResponse.toString());
        }
    }

    private void saveGridToDatabase(String gridName, String difficulty, String gridData, String questionsData) throws SQLException {
        try (Connection connection = DAO.connection.getConnection()) {
            String sql = "INSERT INTO crossword_grids (grid_name, difficulty, grid_data, questions_data) VALUES (?, ?, ?, ?)";
            try (PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setString(1, gridName);
                statement.setString(2, difficulty);
                statement.setString(3, gridData);
                statement.setString(4, questionsData);
                statement.executeUpdate();
            }
        }
    }
}
