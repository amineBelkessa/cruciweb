package Controle;

import Modele.Grid;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/CrosswordServlet")
public class CrosswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        try (Connection conn = DAO.connection.getConnection()) {
            if ("listByDifficulty".equals(action)) {
                // R�cup�rer les grilles par niveau de difficult�
                String difficulty = request.getParameter("difficulty");
                System.out.println(difficulty + " *****la defeculter*************");
                String query = "SELECT id, grid_name, difficulty FROM crossword_grids WHERE difficulty = ?";
                try (PreparedStatement stmt = conn.prepareStatement(query)) {
                    stmt.setString(1, difficulty);
                    ResultSet rs = stmt.executeQuery();
                    List<Grid> grids = new ArrayList<>();
                    while (rs.next()) {
                        grids.add(new Grid(
                                rs.getInt("id"),
                                rs.getString("grid_name"),
                                rs.getString("difficulty")
                        ));
                    }
                    request.setAttribute("grids", grids);
                    request.setAttribute("selectedDifficulty", difficulty);
                }
            } else if ("play".equals(action)) {
                // Charger une grille sp�cifique pour jouer
                int gridId = Integer.parseInt(request.getParameter("gridId"));

                String query = "SELECT grid_data, questions_data FROM crossword_grids WHERE id = ?";
                try (PreparedStatement stmt = conn.prepareStatement(query)) {
                    stmt.setInt(1, gridId);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        request.setAttribute("gridData", rs.getString("grid_data"));
                        request.setAttribute("questionsData", rs.getString("questions_data"));
                    }
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // D�termine quelle vue afficher
        String view = "list.jsp";
        if ("play".equals(action)) {
            view = "play.jsp";
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher(view);
        dispatcher.forward(request, response);
    }

    public static void main(String[] args) throws SQLException {
        String query = "SELECT id, grid_name, difficulty FROM crossword_grids WHERE difficulty = ?";
        try (PreparedStatement stmt = DAO.connection.getConnection().prepareStatement(query)) {
            stmt.setString(1, "easy");
            ResultSet rs = stmt.executeQuery();
            List<Grid> grids = new ArrayList<>();
            while (rs.next()) {
                grids.add(new Grid(
                        rs.getInt("id"),
                        rs.getString("grid_name"),
                        rs.getString("difficulty")
                ));
            }
            System.out.println(grids.get(4).getDifficulty());
        }
    }
}
    

