package utils;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class HistoriquePrix {

    public int id_produit;
    public double new_prix;
    public Date daty;

    public HistoriquePrix(){}

    public HistoriquePrix(int id_produit, double new_price, Date daty) {
        this.id_produit = id_produit;
        this.new_prix = new_price;
        this.daty = daty;
    }

    public int getId_produit() {
        return id_produit;
    }

    public void setId_produit(int id_produit) {
        this.id_produit = id_produit;
    }

    public double getNew_prix() {
        return new_prix;
    }

    public void setNew_prix(double new_prix) {
        this.new_prix = new_prix;
    }

    public Date getDaty() {
        return daty;
    }

    public void setDaty(Date daty) {
        this.daty = daty;
    }

    public static List<HistoriquePrix> selectAll(int id_produit) {
        List<HistoriquePrix> list_product = new ArrayList<>();
        String sql;
        sql = "SELECT * FROM historique_prix Where id_produit = ?";

        try (Connection connection = Connex.connexPostgres(); PreparedStatement preparedStatement = connection.prepareStatement(sql)) {

            preparedStatement.setInt(1, id_produit);

            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    HistoriquePrix produit = new HistoriquePrix();
                    produit.setId_produit(resultSet.getInt("id_produit"));
                    produit.setNew_prix(resultSet.getDouble("new_prix"));
                    produit.setDaty(resultSet.getDate("daty"));

                    list_product.add(produit);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } catch (Exception e) { // Gérer toutes les autres exceptions
            e.printStackTrace();
        }
        return list_product;
    }
}
