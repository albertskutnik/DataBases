package com.example.javaapp.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.SQLException;

public class ShowAvailableSeatsDAO {

    public int getAvailableSeatsForShowtime(int showtimeId) {
        String procedureCall = "{? = call get_available_seats(?)}";
        int availableSeats = -1;

        try (Connection connection = DatabaseConnection.getConnection();
             CallableStatement callableStatement = connection.prepareCall(procedureCall)) {

            callableStatement.registerOutParameter(1, java.sql.Types.INTEGER);
            callableStatement.setInt(2, showtimeId);

            callableStatement.execute();
            availableSeats = callableStatement.getInt(1);

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return availableSeats;
    }
}
