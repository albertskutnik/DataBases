package com.example.javaapp.models;

public class MovieSeatInfo {
    private final String movieTitle;
    private final int availableSeats;

    public MovieSeatInfo(String movieTitle, int availableSeats) {
        this.movieTitle = movieTitle;
        this.availableSeats = availableSeats;
    }

    public String getMovieTitle() {
        return movieTitle;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }
}
