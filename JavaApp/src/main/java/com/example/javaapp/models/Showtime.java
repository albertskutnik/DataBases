package com.example.javaapp.models;

public class Showtime {
    private int showtimeId;
    private String movieTitle;
    private String theaterName;
    private String timeOfShow;

    public Showtime(int showtimeId, String movieTitle, String theaterName, String timeOfShow) {
        this.showtimeId = showtimeId;
        this.movieTitle = movieTitle;
        this.theaterName = theaterName;
        this.timeOfShow = timeOfShow;
    }

    public int getShowtimeId() {
        return showtimeId;
    }

    public String getMovieTitle() {
        return movieTitle;
    }

    public String getTheaterName() {
        return theaterName;
    }

    public String getTimeOfShow() {
        return timeOfShow;
    }
}
