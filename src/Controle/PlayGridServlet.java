package Controle;

import DAO.methode;
import org.json.JSONArray;
import org.json.JSONObject;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/PlayGrid")
public class PlayGridServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String gridIdParam = request.getParameter("id");
            if (gridIdParam == null || gridIdParam.isEmpty()) {
                throw new IllegalArgumentException("ID de la grille manquant.");
            }

            int gridId = Integer.parseInt(gridIdParam);
            methode dao = new methode();
            JSONObject gridData = dao.getGridById(gridId);

            if (gridData != null) {
                request.setAttribute("gridName", gridData.getString("gridName"));
                request.setAttribute("difficulty", gridData.getString("difficulty"));
                request.setAttribute("grid", gridData.getJSONArray("grid").toString());
                request.setAttribute("questions", gridData.getJSONArray("questions").toString());
                request.setAttribute("questions", gridData.getJSONArray("questions").toString());
                RequestDispatcher dispatcher = request.getRequestDispatcher("/play.jsp");
                dispatcher.forward(request, response);
            } else {
                throw new Exception("Grille introuvable !");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Erreur lors du chargement de la grille : " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String gridIdParam = request.getParameter("id");
            if (gridIdParam == null || gridIdParam.isEmpty()) {
                throw new IllegalArgumentException("ID de la grille manquant.");
            }

            int gridId = Integer.parseInt(gridIdParam);

            // Charger la grille et les solutions depuis la base de donn?es
            methode dao = new methode();
            JSONObject gridData = dao.getGridById(gridId);

            if (gridData == null) {
                throw new Exception("Grille introuvable !");
            }

            JSONArray solutionGrid = gridData.getJSONArray("grid");
            JSONArray questions = gridData.getJSONArray("questions");

            // Matrice de validation
            boolean[][] validationMatrix = new boolean[solutionGrid.length()][solutionGrid.getJSONArray(0).length()];
            boolean allCorrect = true;

            // Valider les r?ponses utilisateur
            for (int i = 0; i < questions.length(); i++) {
                JSONObject question = questions.getJSONObject(i);
                String correctAnswer = question.getString("answer").toUpperCase();
                JSONArray cells = question.getJSONArray("cells");

                for (int j = 0; j < cells.length(); j++) {
                    JSONObject cell = cells.getJSONObject(j);
                    int row = cell.getInt("row");
                    int col = cell.getInt("col");

                    String userInput = request.getParameter("cell-" + row + "-" + col);
                    if (userInput != null && userInput.equalsIgnoreCase(correctAnswer.substring(j, j + 1))) {
                        validationMatrix[row][col] = true;
                    } else {
                        validationMatrix[row][col] = false;
                        allCorrect = false;
                    }
                }
            }

            // Passer les donn?es ? la JSP
            request.setAttribute("grid", solutionGrid.toString());
            request.setAttribute("questions", questions.toString());
            request.setAttribute("validationMatrix", validationMatrix);
            request.setAttribute("success", allCorrect);
            doGet(request, response);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/play.jsp");
            dispatcher.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Erreur lors de la validation : " + e.getMessage());
        }
    }
}
