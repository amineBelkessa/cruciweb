# 🧩 CruciWeb — Application Web de Génération de Mots Croisés

![Java](https://img.shields.io/badge/Java-17-orange.svg)
![Servlets](https://img.shields.io/badge/Servlets%20%2F%20JSP-Tomcat%2010-blue.svg)
![Maven](https://img.shields.io/badge/Build-Maven-success.svg)

## 🧠 Contexte du projet

**CruciWeb** est une application web développée en **Java EE** permettant de générer, résoudre et afficher des **grilles de mots croisés dynamiques**.  
Le projet a été conçu dans un cadre pédagogique pour explorer les **technologies web côté serveur**, en particulier **les Servlets, JSP et le modèle MVC**.

---

## ⚙️ Technologies utilisées

- ☕ **Java 17**
- 🌐 **Jakarta EE / Servlets / JSP**
- 🧱 **Apache Tomcat 10**
- 🧩 **Maven** pour la gestion des dépendances
- 🗂️ **JSTL**, **HTML5**, **CSS3**
- 🧠 **Architecture MVC**

---

## 🧩 Architecture du projet

```
Cruci_Web/
├── src/                → Code source Java (servlets, modèles, contrôleurs)
├── WebContent/         → Fichiers JSP, ressources statiques (HTML/CSS/JS)
├── lib/                → Bibliothèques externes
├── build/              → Fichiers compilés
├── .classpath          → Configuration Eclipse
├── .project            → Métadonnées du projet
└── README.md           → Documentation du projet
```

---

## 🚀 Fonctionnalités principales

- 🧮 Génération automatique de grilles de mots croisés  
- ✏️ Interface web pour remplir et vérifier les réponses  
- 📚 Gestion dynamique des définitions et mots depuis un dictionnaire  
- 💾 Sauvegarde et chargement des grilles  
- 🧠 Mode “aide” pour proposer des indices  

---

## 🧰 Déploiement local (Tomcat)

### 1️⃣ Importer le projet dans Eclipse
> File → Import → Existing Projects into Workspace → Sélectionner le dossier `Cruci_Web`

### 2️⃣ Configurer le serveur
> Window → Preferences → Server → Runtime Environments → Add → Apache Tomcat 10

### 3️⃣ Lancer le serveur
> Run → Run on Server

Accès local :
```
http://localhost:8080/Cruci_Web
```

---

## 🧪 Exemple de Servlet

```java
@WebServlet("/GenerateGrid")
public class GenerateGridServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Grid grid = new GridGenerator().generate();
        request.setAttribute("grid", grid);
        request.getRequestDispatcher("grid.jsp").forward(request, response);
    }
}
```

---

## 🧑‍💻 Auteur

**Amine Belkessa**  
🎓 Université Mouloud Mammeri de Tizi-Ouzou (UMMTO)  
✉️ amine.belkessa@univ-rouen.fr  
📚 Projet Java Web — 2024

---

## 🪪 Licence
Projet académique — utilisation pédagogique uniquement.
