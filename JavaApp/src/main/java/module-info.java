module com.example.javaapp {
    requires javafx.controls;
    requires javafx.fxml;
    requires java.sql;


    opens com.example.javaapp to javafx.fxml;
    exports com.example.javaapp;
    exports com.example.javaapp.controllers;
    opens com.example.javaapp.controllers to javafx.fxml;

    opens com.example.javaapp.models to javafx.base;
}