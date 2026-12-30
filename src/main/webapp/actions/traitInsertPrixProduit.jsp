<%@ page import="utils.*, java.util.List, java.sql.*, java.time.LocalDate, java.time.format.DateTimeFormatter" %>
<%
String moisString = request.getParameter("date");
DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
LocalDate localDate = LocalDate.parse(moisString, formatter);
int id_produit = Integer.parseInt(request.getParameter("id_produit"));
Date date = Date.valueOf(localDate);
double prix_produit=Double.parseDouble(request.getParameter("prix_produit"));

Produit p = new Produit();
p.updateProduct(id_produit, prix_produit);

HistoriquePrix hp = new HistoriquePrix(id_produit, prix_produit, date);
DatabaseUtils.insertObject("historique_prix", hp);

response.sendRedirect("insertProduit.jsp");
%>