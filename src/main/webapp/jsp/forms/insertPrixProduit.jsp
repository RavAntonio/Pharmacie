<%@ page import="utils.*, java.util.List" %> <% List<Produit>
  products = DatabaseUtils.getAll("Produits", Produit.class); %>
  <!DOCTYPE html>
  <html lang="en">
    <head>
      <meta charset="UTF-8" />
      <meta name="viewport" content="width=device-width, initial-scale=1.0" />
      <title>Gestion des Produits</title>
      <!-- Bootstrap CSS -->
      <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css"
        rel="stylesheet"
      />
      <!-- Custom CSS -->
      <link rel="stylesheet" href="../../assets/css/style.css" />
    </head>
    <body>
      <header class="header">
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
          <div class="container">
            <a class="navbar-brand" href="../../index.jsp"
              ><img src="../../assets/images/logo.png" alt="Logo"
            /></a>
            <button
              class="navbar-toggler"
              type="button"
              data-bs-toggle="collapse"
              data-bs-target="#navbarNav"
              aria-controls="navbarNav"
              aria-expanded="false"
              aria-label="Toggle navigation"
            >
              <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
              <ul class="navbar-nav">
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertForme.html">Forme</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertUnite.html">Unite</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertMaladie.html">Maladie</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertToerana.html">Toerana</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertTypeProduit.html"
                    >Type Produit</a
                  >
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertLabo.jsp">Labo</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertProduit.jsp">Produits</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertPrixProduit.jsp"
                    >Prix_produits</a
                  >
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="../../jsp/forms/insertVente.jsp">Vente</a>
                </li>
                <li class="nav-item">
                  <select
                    name="table"
                    id="tableDropdown"
                    class="form-select"
                    onchange="redirectToPage()"
                  >
                    <option selected disabled>Recherche</option>
                    <option value="reach_form.jsp">Forme</option>
                    <option value="reach_unite.jsp">Unite</option>
                    <option value="reach_maladie.jsp">Maladie</option>
                    <option value="reach_lieu.jsp">Toerana</option>
                    <option value="reach_type.jsp">Type</option>
                    <option value="reach_labo.jsp">Labo</option>
                    <option value="../../jsp/lists/reach_produit.jsp">Produits</option>
                  </select>
                </li>
              </ul>
            </div>
          </div>
        </nav>
      </header>

      <!-- Form Section -->
      <section class="py-5">
        <div class="container">
          <h1 class="mb-4">Modifier un Produit</h1>
          <form action="../../actions/traitInsertPrixProduit.jsp" method="get">
            <div class="mb-3">
              <label for="id_produit" class="form-label">Produit</label>
              <select name="id_produit" id="id_produit" class="form-select">
                <option>Produit</option>
                <% for (Produit p : products) { %>
                <option value="<%= p.getId_produit() %>">
                  <%= p.getNom_produit() %>
                </option>
                <% } %>
              </select>
            </div>
            <label for="">Date</label>
            <input type="date" name="date" id="" class="form-select" />
            <div class="mb-3">
              <label for="prix_produit" class="form-label">Prix (AR)</label>
              <input
                type="number"
                id="prix_produit"
                name="prix_produit"
                class="form-control"
              />
            </div>

            <button type="submit" class="btn btn-primary">Ajouter</button>
          </form>
        </div>
      </section>

      <!-- Product Table Section -->
      <section class="py-5">
        <div class="container">
          <h2 class="mb-4">Liste des Produits</h2>
          <table class="table table-bordered">
            <thead>
              <tr>
                <th>Nom du Produit</th>
                <th>Prix (AR)</th>
              </tr>
            </thead>
            <tbody>
              <% for (Produit p : products) { %>
              <tr>
                <td><%= p.getNom_produit() %></td>
                <td><%= p.getPrix_produit() %></td>
              </tr>
              <% } %>
            </tbody>
          </table>
        </div>
      </section>

      <!-- Footer -->
      <footer class="bg-dark text-white py-3">
        <div class="container text-center">
          &copy; 2025 - Gestion de Pharmacie
        </div>
      </footer>

      <script>
        function redirectToPage() {
          const dropdown = document.getElementById("tableDropdown");
          const selectedValue = dropdown.value;
          if (selectedValue) {
            window.location.href = selectedValue;
          }
        }
      </script>
      <!-- Bootstrap JS -->
      <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
  </html>
</Produit>
