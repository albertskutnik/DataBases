package com.example.javaapp.controllers;

import com.example.javaapp.DAO.UserDAO;
import com.example.javaapp.models.User;
import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.TextField;

public class UserController {

    @FXML
    private TextField userIdField;  // Pole do podania ID użytkownika
    @FXML
    private TextField firstNameField;
    @FXML
    private TextField lastNameField;
    @FXML
    private TextField emailField;
    @FXML
    private TextField phoneField;
    @FXML
    private TextField passwordField;

    public void onCreateUser() {
        try {
            if (userIdField.getText().isEmpty()) {
                showAlert("Error", "User ID cannot be empty.");
                return;
            }

            long userId;
            try {
                userId = Long.parseLong(userIdField.getText());
            } catch (NumberFormatException e) {
                showAlert("Error", "Invalid User ID. Please enter a valid number.");
                return;
            }

            String firstName = firstNameField.getText();
            String lastName = lastNameField.getText();
            String email = emailField.getText();
            String phone = phoneField.getText();
            String password = passwordField.getText();

            User user = new User(
                    userId,
                    firstName,
                    lastName,
                    email,
                    phone,
                    password,
                    0
            );

            UserDAO userDAO = new UserDAO();
            boolean success = userDAO.addUser(user);

            if (success) {
                showAlert("Success", "User created successfully!");
                clearFields();
            } else {
                showAlert("Error", "Failed to create user.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            showAlert("Error", "An error occurred while creating the user.");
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
        userIdField.clear();
        firstNameField.clear();
        lastNameField.clear();
        emailField.clear();
        phoneField.clear();
        passwordField.clear();
    }
}
