package com.example.javaapp.controllers;

import com.example.javaapp.DAO.MoviesDAO;
import com.example.javaapp.models.Movie;
import javafx.fxml.FXML;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.Stage;

import java.util.List;

public class MoviesController {

    @FXML
    private TableView<Movie> moviesTable;

    @FXML
    private TableColumn<Movie, Integer> colMovieId;

    @FXML
    private TableColumn<Movie, String> colTitle;

    @FXML
    private TableColumn<Movie, String> colGenre;

    @FXML
    private TableColumn<Movie, Integer> colDuration;

    private MoviesDAO moviesDAO;

    public void initialize() {
        moviesDAO = new MoviesDAO();

        colMovieId.setCellValueFactory(new PropertyValueFactory<>("movieId"));
        colTitle.setCellValueFactory(new PropertyValueFactory<>("title"));
        colGenre.setCellValueFactory(new PropertyValueFactory<>("genre"));
        colDuration.setCellValueFactory(new PropertyValueFactory<>("duration"));

        loadMovies();
    }

    private void loadMovies() {
        List<Movie> movies = moviesDAO.getAllMovies();
        moviesTable.getItems().setAll(movies);
    }

    @FXML
    public void onClose() {
        Stage stage = (Stage) moviesTable.getScene().getWindow();
        stage.close();
    }
}
