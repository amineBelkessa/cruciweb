package Controle;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/register")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2, // 2 MB
        maxFileSize = 1024 * 1024 * 50,      // 50 MB
        maxRequestSize = 1024 * 1024 * 4000   // 100 MB
)
public class register extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public register() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nom = request.getParameter("n");
        String prenom = request.getParameter("p");
        String birth = request.getParameter("b");
        String user = request.getParameter("user");
        String mot = request.getParameter("mot");
        mot = DAO.methode.encrypt(mot);
        String email = request.getParameter("Email");

        Part filePart = request.getPart("photo");
        InputStream inputStream = null;

        if (filePart != null) {
            inputStream = filePart.getInputStream();
        }

        Connection conn = null;
        String message = null;

        try {
            conn = DAO.connection.getConnection();

            String sql = "INSERT INTO client (id, nom, prenom, date_nessence, user, passe, photo, Email) VALUES (NULL, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement statement = conn.prepareStatement(sql);

            statement.setString(1, nom);
            statement.setString(2, prenom);
            statement.setString(3, birth);
            statement.setString(4, user);
            statement.setString(5, mot);

            if (inputStream != null) {
                statement.setBlob(6, inputStream);
            } else {
                statement.setNull(6, java.sql.Types.BLOB);
            }

            statement.setString(7, email);

            int row = statement.executeUpdate();
            if (row > 0) {
                message = "User registered successfully!";
            }
        } catch (SQLException ex) {
            message = "Database error: " + ex.getMessage();
            ex.printStackTrace();
        } finally {
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }

            request.setAttribute("Message", message);
            getServletContext().getRequestDispatcher("/validationc.jsp").forward(request, response);
        }
    }
}
