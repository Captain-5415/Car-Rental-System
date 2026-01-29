package com.carrental.dao;

import com.carrental.model.Car;
import com.carrental.util.DBConnection;

import java.sql.*;
import java.util.*;

public class CarDAO {

    public boolean addCar(Car car) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO cars(provider_id,brand,model,price_per_day,availability) VALUES(?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, car.getProviderId());
            ps.setString(2, car.getBrand());
            ps.setString(3, car.getModel());
            ps.setDouble(4, car.getPricePerDay());
            ps.setString(5, "AVAILABLE");

            if (ps.executeUpdate() > 0)
                status = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
    
    public List<Car> getCarsByProvider(int providerId) {
        List<Car> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM cars WHERE provider_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, providerId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Car car = new Car();
                car.setCarId(rs.getInt("car_id"));
                car.setProviderId(rs.getInt("provider_id"));
                car.setBrand(rs.getString("brand"));
                car.setModel(rs.getString("model"));
                car.setPricePerDay(rs.getDouble("price_per_day"));
                car.setAvailability(rs.getString("availability"));
                list.add(car);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
 // Get car by ID
    public Car getCarById(int carId) {
        Car car = null;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM cars WHERE car_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, carId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                car = new Car();
                car.setCarId(rs.getInt("car_id"));
                car.setProviderId(rs.getInt("provider_id"));
                car.setBrand(rs.getString("brand"));
                car.setModel(rs.getString("model"));
                car.setPricePerDay(rs.getDouble("price_per_day"));
                car.setAvailability(rs.getString("availability"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return car;
    }

    // Update car
    public boolean updateCar(Car car) {
        boolean status = false;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE cars SET brand=?, model=?, price_per_day=?, availability=? WHERE car_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, car.getBrand());
            ps.setString(2, car.getModel());
            ps.setDouble(3, car.getPricePerDay());
            ps.setString(4, car.getAvailability());
            ps.setInt(5, car.getCarId());

            if (ps.executeUpdate() > 0) status = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // Delete car
    public boolean deleteCar(int carId) {
        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            // Step 1: Check availability
            String checkSql = "SELECT availability FROM cars WHERE car_id=?";
            PreparedStatement checkPs = con.prepareStatement(checkSql);
            checkPs.setInt(1, carId);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                String availability = rs.getString("availability");

                if (!"AVAILABLE".equalsIgnoreCase(availability)) {
                    return false; // BLOCK delete
                }
            }

            // Step 2: Delete car
            String deleteSql = "DELETE FROM cars WHERE car_id=?";
            PreparedStatement ps = con.prepareStatement(deleteSql);
            ps.setInt(1, carId);

            if (ps.executeUpdate() > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }


    
    public List<Car> getAvailableCars() {
        List<Car> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM cars WHERE availability='AVAILABLE'";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Car car = new Car();
                car.setCarId(rs.getInt("car_id"));
                car.setProviderId(rs.getInt("provider_id"));
                car.setBrand(rs.getString("brand"));
                car.setModel(rs.getString("model"));
                car.setPricePerDay(rs.getDouble("price_per_day"));
                car.setAvailability(rs.getString("availability"));
                list.add(car);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public Car getCarById1(int carId) {
        Car car = null;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM cars WHERE car_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, carId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                car = new Car();
                car.setCarId(rs.getInt("car_id"));
                car.setProviderId(rs.getInt("provider_id"));
                car.setBrand(rs.getString("brand"));
                car.setModel(rs.getString("model"));
                car.setPricePerDay(rs.getDouble("price_per_day"));
                car.setAvailability(rs.getString("availability"));
            }
        } catch(Exception e) {
            e.printStackTrace();
        }
        return car;
    }

    public void updateAvailability(int carId, String status) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE cars SET availability=? WHERE car_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, carId);
            ps.executeUpdate();
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
    
    public void updateCarAvailability(int carId, String availability) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE cars SET availability=? WHERE car_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, availability);
            ps.setInt(2, carId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    
    
    
    
    public int countCars() {
        int count = 0;
        try {
            Connection con = DBConnection.getConnection();
            ResultSet rs = con.prepareStatement(
                "SELECT COUNT(*) FROM cars").executeQuery();
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    public List<Car> getAllCars() {
        List<Car> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();

            String sql = """
                SELECT c.car_id, c.provider_id, c.brand, c.model,
                       c.price_per_day, c.availability,
                       u.name AS provider_name
                FROM cars c
                JOIN users u ON c.provider_id = u.user_id
            """;

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Car c = new Car();
                c.setCarId(rs.getInt("car_id"));
                c.setProviderId(rs.getInt("provider_id"));
                c.setBrand(rs.getString("brand"));
                c.setModel(rs.getString("model"));
                c.setPricePerDay(rs.getDouble("price_per_day"));
                c.setAvailability(rs.getString("availability"));
                c.setProviderName(rs.getString("provider_name")); // ⭐ NEW

                list.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }



    
    
    

    
}
