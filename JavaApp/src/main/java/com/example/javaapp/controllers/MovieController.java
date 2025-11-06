package com.example.javaapp.controllers;

import com.example.javaapp.DAO.MovieDAO;
import com.example.javaapp.models.Movie;
import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.TextField;

public class MovieController {

    @FXML
    private TextField movieIdField;
    @FXML
    private TextField titleField;
    @FXML
    private TextField genreField;
    @FXML
    private TextField durationField;
    @FXML
    private TextField descriptionField;

    public void onCreateMovie() {
        try {
            if (movieIdField.getText().isEmpty()) {
                showAlert("Error", "Movie ID cannot be empty.");
                return;
            }

            int movieId;
            try {
                movieId = Integer.parseInt(movieIdField.getText());
            } catch (NumberFormatException e) {
                showAlert("Error", "Invalid Movie ID. Please enter a valid number.");
                return;
            }

            String title = titleField.getText();
            String genre = genreField.getText();
            int duration;
            try {
                duration = Integer.parseInt(durationField.getText());
            } catch (NumberFormatException e) {
                showAlert("Error", "Invalid Duration. Please enter a valid number.");
                return;
            }
            String description = descriptionField.getText();

            Movie movie = new Movie(movieId, title, genre, duration, description);

            MovieDAO movieDAO = new MovieDAO();
            boolean success = movieDAO.addMovie(movie);

            if (success) {
                showAlert("Success", "Movie added successfully!");
                clearFields();
            } else {
                showAlert("Error", "Failed to add movie.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            showAlert("Error", "An error occurred while adding the movie.");
        }
    }

    private void showAlert(String title, String message) {
        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }

    private void clearFields() {
        movieIdField.clear();
        titleField.clear();
        genreField.clear();
        durationField.clear();
        descriptionField.clear();
    }
}