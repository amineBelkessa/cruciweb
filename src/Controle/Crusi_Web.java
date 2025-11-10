package Controle;


import Modele.user;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/Crusi_Web")
public class Crusi_Web extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Crusi_Web() {
        super();
    }

    HttpSession session;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) {


        String act = request.getParameter("action");


        System.out.println(act);
        session = request.getSession(false);
        switch (act) {

            case "login":
                try {
                    login(request, response);
                } catch (Exception e) {
                    // TODO Auto-generated catch block
                    e.printStackTrace();
                }
                break;
            case "Acces":
                try {
                    autadmin(request, response);
                } catch (Exception e) {
                    // TODO: handle exception
                }
            case "Register":
                try {
                    register(request, response);
                } catch (Exception e) {
                    // TODO: handle exception
                }
        }
    }


    private void autadmin(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String u = request.getParameter("user");
        String mot = request.getParameter("mot");
        mot = DAO.methode.encrypt(mot);

        System.out.println("u = " + u + " mot = " + mot);
        user a;
        a = DAO.methode.verifierAdmine(u, mot);
        if (a != null) {
            session = request.getSession(false);
            session.setAttribute("a", a);
            request.setAttribute("a", a);
            request.getRequestDispatcher("home.jsp").forward(request, response);
        } else {
            a = DAO.methode.ver(u);
            if (a == null) {

                request.getRequestDispatcher("authontification.jsp").forward(request, response);
            } else {
                session = request.getSession(false);
                session.setAttribute("a", a);

                request.setAttribute("a", a);

                request.getRequestDispatcher("autadmin.jsp").forward(request, response);

            }


        }
    }

    private void login(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String username = request.getParameter("username");

        System.out.println(username);
        String password = request.getParameter("password");
        password = DAO.methode.encrypt(password);
        System.out.println("__________" + password);

        user a;
        a = DAO.methode.userverifierUser("" + username, "" + password);
        if (a != null) {
            //System.out.println(a.getId());
            session = request.getSession(false);
            session.setAttribute("a", a);
            request.setAttribute("a", a);
            request.getRequestDispatcher("home.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }

    }

    private void register(HttpServletRequest request, HttpServletResponse response) throws Exception {
        // TODO Auto-generated method stub
        // gets values of text fields
        String nom = request.getParameter("n");
        System.out.println("nom : " + nom);
        String prenom = request.getParameter("p");
        System.out.println("prenom : " + prenom);
        String birth = request.getParameter("b");
        System.out.println("brith : " + birth);
        String user = request.getParameter("user");
        System.out.println("user : " + user);
        String mot = request.getParameter("mot");
        System.out.println("user : " + mot);
        String email = request.getParameter("Email");
        System.out.println("user : " + email);
//				
//				InputStream inputStream = null;	// input stream of the upload file
//				
//				// obtains the upload file part in this multipart request
//				Part filePart = request.getPart("photo");
//				if (filePart != null) {
//					// prints out some information for debugging
//					System.out.println(filePart.getName());
//					System.out.println(filePart.getSize());
//					System.out.println(filePart.getContentType());
//					
//					// obtains input stream of the upload file
//					inputStream = filePart.getInputStream();
//				}
//				
//				Connection conn = null;	// connection to the database
//				String message = null;	// message will be sent back to client
//				
//				try {
//					// connects to the database
//					DriverManager.registerDriver(new com.mysql.jdbc.Driver());
//					conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
//
//					// constructs SQL statement
//					String sql = "INSERT INTO `client` (`id`, `nom`, `prenom`, `date_nessence`, `user`, `passe`, `photo`,`Email`) VALUES (NULL, ?, ?, ?, ?, ?,?,? );";
//					PreparedStatement statement = conn.prepareStatement(sql);//System.out.println(num_ville+" "+nom+" "+lat+" "+lng+" "+inputStream);
//					
//					statement.setString(1, nom);
//					statement.setString(2, prenom);
//				    statement.setString(3, birth);
//					statement.setString(4, user);
//					statement.setString(5, mot);
//					statement.setString(7, email);
//					
//					if (inputStream != null) {System.out.println("inputstream");
//						// fetches input stream of the upload file for the blob column
//						statement.setBlob(6, inputStream);
//					
//
//					}
//					// sends the statement to the database server
//					int row = statement.executeUpdate();
//					if (row > 0) {
//						message = "File uploaded and saved into database";
//					}
//				} catch (SQLException ex) {
//					message = "ERROR: " + ex.getMessage();
//					ex.printStackTrace();
//				} finally {
//					if (conn != null) {
//						// closes the database connection
//						try {
//							conn.close();
//						} catch (SQLException ex) {
//							ex.printStackTrace();
//						}
//					}
//					// sets the message in request scope
//					request.setAttribute("Message", message);
//					
//					// forwards to the message page
//					getServletContext().getRequestDispatcher("/validationc.jsp").forward(request, response);
//				}
    }

}


