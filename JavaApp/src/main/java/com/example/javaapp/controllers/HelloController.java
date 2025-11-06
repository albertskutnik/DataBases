package com.example.javaapp.controllers;

import com.example.javaapp.DAO.ReservationDAO;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.control.Alert;
import javafx.scene.control.TextInputDialog;
import javafx.stage.Stage;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class HelloController {

    @FXML
    public void onCreateUser() {
        try {
            // Załaduj widok user-view.fxml
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("/com/example/javaapp/user-view.fxml"));
            Scene scene = new Scene(fxmlLoader.load());

            // Utwórz nowe okno
            Stage stage = new Stage();
            stage.setTitle("Create User");
            stage.setScene(scene);
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @FXML
    public void onShowUsers() {
        try {
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("/com/example/javaapp/showusers-view.fxml"));
            Scene scene = new Scene(fxmlLoader.load());
            Stage stage = new Stage();
            stage.setTitle("Users List");
            stage.setScene(scene);
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }


    @FXML
    public void onShowMovies() {
        try {
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("/com/example/javaapp/movies-view.fxml"));
            Scene scene = new Scene(fxmlLoader.load());
            Stage stage = new Stage();
            stage.setTitle("Movies");
            stage.setScene(scene);
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @FXML
    public void onShowAvailableSeats() {
        try {
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("/com/example/javaapp/show-available-seats.fxml"));
            Scene scene = new Scene(fxmlLoader.load());
            Stage stage = new Stage();
            stage.setTitle("Available Seats");
            stage.setScene(scene);
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @FXML
    public void onShowTheaterInfo() {
        try {
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("/com/example/javaapp/theater-view.fxml"));
            Scene scene = new Scene(fxmlLoader.load());
            Stage stage = new Stage();
            stage.setTitle("Theater Information");
            stage.setScene(scene);
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @FXML
    public void onShowRepertoire() {
        try {
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("/com/example/javaapp/repertoire-view.fxml"));
            Scene scene = new Scene(fxmlLoader.load());

            Stage stage = new Stage();
            stage.setTitle("Repertoire");
            stage.setScene(scene);
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void onMakeReservation() {
        try {
            // Pobieranie danych od użytkownika
            long userId = getLongFromInput("Enter User ID:");
            long showtimeId = getLongFromInput("Enter Showtime ID:");
            long theaterId = getLongFromInput("Enter Theater ID:");
            double totalPrice = getDoubleFromInput("Enter Total Price:");

            // Wywołanie metody DAO
            ReservationDAO reservationDAO = new ReservationDAO();
            reservationDAO.makeReservation(userId, showtimeId, theaterId, totalPrice, 0);

            showAlert("Success", "Reservation created successfully!");

        } catch (Exception e) {
            showAlert("Error", "Failed to create reservation: " + e.getMessage());
        }
    }

    @FXML
    public void onAddMovie() {
        try {
            FXMLLoader fxmlLoader = new FXMLLoader(getClass().getResource("/com/example/javaapp/movie-view.fxml"));
            Scene scene = new Scene(fxmlLoader.load());

            Stage stage = new Stage();
            stage.setTitle("Add Movie");
            stage.setScene(scene);
            stage.show();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }





    private long getLongFromInput(String prompt) {
        TextInputDialog dialog = new TextInputDialog();
        dialog.setTitle("Input Required");
        dialog.setHeaderText(prompt);
        Optional<String> result = dialog.showAndWait();
        return result.map(Long::parseLong).orElseThrow(() -> new RuntimeException("Invalid input"));
    }

    private double getDoubleFromInput(String prompt) {
        TextInputDialog dialog = new TextInputDialog();
        dialog.setTitle("Input Required");
        dialog.setHeaderText(prompt);
        Optional<String> result = dialog.showAndWait();
        return result.map(Double::parseDouble).orElseThrow(() -> new RuntimeException("Invalid input"));
    }

    private void showAlert(String title, String message) {
        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}
