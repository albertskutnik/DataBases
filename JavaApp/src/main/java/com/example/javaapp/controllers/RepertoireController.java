package com.example.javaapp.controllers;

import com.example.javaapp.DAO.RepertoireDAO;
import com.example.javaapp.models.Showtime;
import javafx.fxml.FXML;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.Stage;

import java.util.List;

public class RepertoireController {

    @FXML
    private TableView<Showtime> showtimeTable;

    @FXML
    private TableColumn<Showtime, Integer> colShowtimeId;

    @FXML
    private TableColumn<Showtime, String> colMovieTitle;

    @FXML
    private TableColumn<Showtime, String> colTheaterName;

    @FXML
    private TableColumn<Showtime, String> colTimeOfShow;

    private RepertoireDAO repertoireDAO;

    public void initialize() {
        repertoireDAO = new RepertoireDAO();

        // Powiązanie kolumn z właściwościami modelu
        colShowtimeId.setCellValueFactory(new PropertyValueFactory<>("showtimeId"));
        colMovieTitle.setCellValueFactory(new PropertyValueFactory<>("movieTitle"));
        colTheaterName.setCellValueFactory(new PropertyValueFactory<>("theaterName"));
        colTimeOfShow.setCellValueFactory(new PropertyValueFactory<>("timeOfShow"));

        loadShowtimes();
    }

    private void loadShowtimes() {
        List<Showtime> showtimes = repertoireDAO.getAllShowtimes();
        showtimeTable.getItems().setAll(showtimes);
    }

    @FXML
    public void onClose() {
        Stage stage = (Stage) showtimeTable.getScene().getWindow();
        stage.close();
    }
}
