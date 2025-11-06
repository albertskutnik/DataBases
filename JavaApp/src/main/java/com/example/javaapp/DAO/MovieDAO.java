package com.example.javaapp.DAO;

import com.example.javaapp.models.Movie;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class MovieDAO {

    public boolean addMovie(Movie movie) {
        String query = "INSERT INTO Movie (movie_id, title, genre, duration, description) " +
                "VALUES (?, ?, ?, ?, ?)";

        try (Connection connection = DatabaseConnection.getConnection();

             PreparedStatement statement = connection.prepareStatement(query)) {


            connection.setAutoCommit(true);
            statement.setInt(1, movie.getMovieId());
            statement.setString(2, movie.getTitle());
            statement.setString(3, movie.getGenre());
            statement.setInt(4, movie.getDuration());
            statement.setString(5, movie.getDescription());

            int rowsAffected = statement.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
