package com.example.javaapp.models;

public class Theater {
    private int theaterId;
    private String theaterName;
    private int capacity;

    public Theater(int theaterId, String theaterName, int capacity) {
        this.theaterId = theaterId;
        this.theaterName = theaterName;
        this.capacity = capacity;
    }

    public int getTheaterId() {
        return theaterId;
    }

    public void setTheaterId(int theaterId) {
        this.theaterId = theaterId;
    }

    public String getTheaterName() {
        return theaterName;
    }

    public void setTheaterName(String theaterName) {
        this.theaterName = theaterName;
    }

    public int getCapacity() {
        return capacity;
    }

    public void setCapacity(int capacity) {
        this.capacity = capacity;
    }
}
