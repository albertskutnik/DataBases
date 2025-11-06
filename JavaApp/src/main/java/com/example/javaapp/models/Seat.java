package com.example.javaapp.models;

public class Seat {
    private int seatId;
    private int showtimeId;
    private String seatNumber;

    public Seat(int seatId, int showtimeId, String seatNumber) {
        this.seatId = seatId;
        this.showtimeId = showtimeId;
        this.seatNumber = seatNumber;
    }

    public int getSeatId() {
        return seatId;
    }

    public String getSeatNumber() {
        return seatNumber;
    }
}
