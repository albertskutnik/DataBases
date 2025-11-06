package com.example.javaapp.controllers;

import com.example.javaapp.DAO.ReservationDAO;
import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.TextField;

public class ReservationController {

    @FXML
    private TextField userIdField;

    @FXML
    private TextField showtimeIdField;

    @FXML
    private TextField theaterIdField;

    @FXML
    private TextField totalPriceField;

    public void onMakeReservation() {
        try {
            // Pobieranie danych z pól tekstowych
            long userId = Long.parseLong(userIdField.getText());
            long showtimeId = Long.parseLong(showtimeIdField.getText());
            long theaterId = Long.parseLong(theaterIdField.getText());
            double totalPrice = Double.parseDouble(totalPriceField.getText());

            // Wywołanie DAO do stworzenia rezerwacji
            ReservationDAO reservationDAO = new ReservationDAO();
            reservationDAO.makeReservation(userId, showtimeId, theaterId, totalPrice, 0);

            showAlert("Success", "Reservation created successfully!");

        } catch (NumberFormatException e) {
            showAlert("Error", "Invalid input: " + e.getMessage());
        } catch (Exception e) {
            showAlert("Error", "Failed to create reservation: " + e.getMessage());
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
