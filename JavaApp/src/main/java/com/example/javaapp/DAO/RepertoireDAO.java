package com.example.javaapp.DAO;

import com.example.javaapp.models.Seat;
import com.example.javaapp.models.Showtime;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RepertoireDAO {

    public List<Showtime> getAllShowtimes() {
        List<Showtime> showtimes = new ArrayList<>();
        String query = "SELECT s.showtime_id, m.title AS movie_title, t.theater_name, s.time_of_show " +
                "FROM Showtime s " +
                "JOIN Movie m ON s.movie_id = m.movie_id " +
                "JOIN Theater t ON s.theater_id = t.theater_id";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(query);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                showtimes.add(new Showtime(
                        resultSet.getInt("showtime_id"),
                        resultSet.getString("movie_title"),
                        resultSet.getString("theater_name"),
                        resultSet.getTimestamp("time_of_show").toString()
                ));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return showtimes;
    }
}
