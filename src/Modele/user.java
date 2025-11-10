package Modele;

public class user {
    private int id;
    private String user_name;
    private String password;
    private String role;
    private String nom;
    private String prenom;
    private String base64Image;


    public user() {
        super();
        // TODO Auto-generated constructor stub
    }

    public user(int id, String user_name, String password, String role, String nom, String prenom, String base64Image) {
        super();
        this.id = id;
        this.user_name = user_name;
        this.password = password;
        this.role = role;
        this.nom = nom;
        this.prenom = prenom;
        this.base64Image = base64Image;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public String getBase64Image() {
        return base64Image;
    }

    public void setBase64Image(String base64Image) {
        this.base64Image = base64Image;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUser_name() {
        return user_name;
    }

    public void setUser_name(String user_name) {
        this.user_name = user_name;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }
}
