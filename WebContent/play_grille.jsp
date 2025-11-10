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
private static final long serialVersionUID = 1L;

@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
try {
// R?cup?ration de l'ID de la grille
int gridId = Integer.parseInt(request.getParameter("id"));
request.setAttribute("id", gridId);

// Appel ? la DAO pour r?cup?rer les donn?es
methode dao = new methode();
JSONObject gridData = dao.getGridById(gridId);

// V?rification que les donn?es existent
if (gridData == null) {
response.sendError(HttpServletResponse.SC_NOT_FOUND, "Grille introuvable");
return;
}

// Passage des donn?es JSON au JSP
request.setAttribute("gridName", gridData.getString("gridName"));
request.setAttribute("difficulty", gridData.getString("difficulty"));
request.setAttribute("grid", gridData.getJSONArray("grid").toString());
request.setAttribute("questions", gridData.getJSONArray("questions").toString());

// Redirection vers le fichier JSP
RequestDispatcher dispatcher = request.getRequestDispatcher("/play.jsp");
dispatcher.forward(request, response);
} catch (NumberFormatException e) {
response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID de grille invalide.");
} catch (Exception e) {
e.printStackTrace();
response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Erreur lors du chargement de la grille.");
}
}
}
