package com.example.javaapp.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.SQLException;

public class ReservationDAO {
    public void makeReservation(long userId, long showtimeId, long theaterId, double totalPrice, int paymentStatus) {
        String callProcedureQuery = "{CALL makeReservation(?, ?, ?, ?, ?)}";

        try (Connection connection = DatabaseConnection.getConnection();
             CallableStatement callableStatement = connection.prepareCall(callProcedureQuery)) {

            // Parametry procedury
            callableStatement.setLong(1, userId);
            callableStatement.setLong(2, showtimeId);
            callableStatement.setLong(3, theaterId);
            callableStatement.setDouble(4, totalPrice);
            callableStatement.setInt(5, paymentStatus);

            callableStatement.execute();

            System.out.println("Reservation created successfully!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
