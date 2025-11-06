package com.example.javaapp.controllers;

import com.example.javaapp.DAO.TheaterDAO;
import com.example.javaapp.models.Theater;
import javafx.fxml.FXML;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.Stage;

import java.util.List;

public class TheaterController {

    @FXML
    private TableView<Theater> theaterTable;

    @FXML
    private TableColumn<Theater, Integer> colTheaterId;

    @FXML
    private TableColumn<Theater, String> colTheaterName;

    @FXML
    private TableColumn<Theater, Integer> colCapacity;

    private TheaterDAO theaterDAO;

    public void initialize() {
        // Ustawienie DAO
        theaterDAO = new TheaterDAO();

        // Powiązanie kolumn z właściwościami modelu
        colTheaterId.setCellValueFactory(new PropertyValueFactory<>("theaterId"));
        colTheaterName.setCellValueFactory(new PropertyValueFactory<>("theaterName"));
        colCapacity.setCellValueFactory(new PropertyValueFactory<>("capacity"));

        // Załaduj dane do tabeli
        loadTheaterInfo();
    }

    private void loadTheaterInfo() {
        List<Theater> theaters = theaterDAO.getAllTheaters();
        theaterTable.getItems().setAll(theaters);
    }

    @FXML
    public void onClose() {
        // Zamknij aktualne okno
        Stage stage = (Stage) theaterTable.getScene().getWindow();
        stage.close();
    }
}
