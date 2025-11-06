package com.example.javaapp.controllers;

import com.example.javaapp.DAO.ShowAvailableSeatsDAO;
import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.Button;
import javafx.scene.control.TextField;

public class ShowAvailableSeatsController {

    @FXML
    private TextField showtimeIdField;

    @FXML
    private Button checkSeatsButton;

    private final ShowAvailableSeatsDAO dao = new ShowAvailableSeatsDAO();

    @FXML
    public void onCheckAvailableSeats() {
        try {
            int showtimeId = Integer.parseInt(showtimeIdField.getText());
            int availableSeats = dao.getAvailableSeatsForShowtime(showtimeId);

            showAlert("Available Seats", "Showtime ID: " + showtimeId + "\nAvailable Seats: " + availableSeats);
        } catch (NumberFormatException e) {
            showAlert("Error", "Please enter a valid Showtime ID.");
        } catch (Exception e) {
            showAlert("Error", "An error occurred: " + e.getMessage());
        }
    }

    private void showAlert(String title, String message) {
        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}
