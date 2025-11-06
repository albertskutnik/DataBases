package com.example.javaapp.DAO;

import com.example.javaapp.models.Theater;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TheaterDAO {

    public List<Theater> getAllTheaters() {
        List<Theater> theaters = new ArrayList<>();
        String query = "SELECT * FROM Theater";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                theaters.add(new Theater(
                        resultSet.getInt("theater_id"),
                        resultSet.getString("theater_name"),
                        resultSet.getInt("capacity")
                ));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return theaters;
    }
}
