package com.carrental.dao;

import com.carrental.model.Booking;
import com.carrental.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    /* ================= ADD BOOKING ================= */
    public boolean addBooking(Booking booking) {
        boolean status = false;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO bookings(car_id, consumer_id, start_date, end_date, total_price, status) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, booking.getCarId());
            ps.setInt(2, booking.getConsumerId());
            ps.setString(3, booking.getStartDate());
            ps.setString(4, booking.getEndDate());
            ps.setDouble(5, booking.getTotalPrice());
            ps.setString(6, booking.getStatus());

            if (ps.executeUpdate() > 0)
                status = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    /* ================= CONSUMER BOOKINGS ================= */
    public List<Booking> getBookingsByConsumer(int consumerId) {
        List<Booking> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM bookings WHERE consumer_id=? ORDER BY booking_id DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, consumerId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Booking b = new Booking();
                b.setBookingId(rs.getInt("booking_id"));
                b.setCarId(rs.getInt("car_id"));
                b.setConsumerId(rs.getInt("consumer_id"));
                b.setStartDate(rs.getString("start_date"));
                b.setEndDate(rs.getString("end_date"));
                b.setTotalPrice(rs.getDouble("total_price"));
                b.setStatus(rs.getString("status"));
                list.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /* ================= PROVIDER BOOKINGS ================= */
    public List<Booking> getBookingsByProvider(int providerId) {
        List<Booking> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql =
                "SELECT b.* FROM bookings b " +
                "JOIN cars c ON b.car_id = c.car_id " +
                "WHERE c.provider_id=? ORDER BY b.booking_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, providerId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Booking b = new Booking();
                b.setBookingId(rs.getInt("booking_id"));
                b.setCarId(rs.getInt("car_id"));
                b.setConsumerId(rs.getInt("consumer_id"));
                b.setStartDate(rs.getString("start_date"));
                b.setEndDate(rs.getString("end_date"));
                b.setTotalPrice(rs.getDouble("total_price"));
                b.setStatus(rs.getString("status"));
                list.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /* ================= UPDATE BOOKING STATUS ================= */
    public boolean updateBookingStatus(int bookingId, String status) {
        boolean result = false;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE bookings SET status=? WHERE booking_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, bookingId);

            if (ps.executeUpdate() > 0)
                result = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    /* ================= GET CAR ID FROM BOOKING ================= */
    public int getCarIdByBookingId(int bookingId) {
        int carId = -1;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT car_id FROM bookings WHERE booking_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            if (rs.next())
                carId = rs.getInt("car_id");

        } catch (Exception e) {
            e.printStackTrace();
        }
        return carId;
    }

    /* ================= CHECK APPROVED BOOKING ================= */
    public boolean isApprovedBookingExists(int carId) {
        boolean exists = false;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT 1 FROM bookings WHERE car_id=? AND status='APPROVED'";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, carId);
            ResultSet rs = ps.executeQuery();

            if (rs.next())
                exists = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return exists;
    }

    /* ================= REJECT OTHER BOOKINGS ================= */
    public void rejectOtherBookings(int carId, int approvedBookingId) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE bookings SET status='REJECTED' "
                       + "WHERE car_id=? AND booking_id!=? AND status='PENDING'";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, carId);
            ps.setInt(2, approvedBookingId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* ================= REJECT BOOKING ================= */
    public boolean rejectBooking(int bookingId, int carId) {
        boolean status = false;
        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            PreparedStatement ps1 =
                con.prepareStatement("UPDATE bookings SET status='REJECTED' WHERE booking_id=?");
            ps1.setInt(1, bookingId);
            ps1.executeUpdate();

            PreparedStatement ps2 =
                con.prepareStatement("UPDATE cars SET availability='AVAILABLE' WHERE car_id=?");
            ps2.setInt(1, carId);
            ps2.executeUpdate();

            con.commit();
            status = true;

        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) {}
            e.printStackTrace();
        }
        return status;
    }

    /* ================= RETURN CAR ================= */
    public boolean returnCar(int bookingId, int carId) {
        boolean status = false;
        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            PreparedStatement ps1 =
                con.prepareStatement("UPDATE bookings SET status='RETURNED' WHERE booking_id=?");
            ps1.setInt(1, bookingId);
            ps1.executeUpdate();

            PreparedStatement ps2 =
                con.prepareStatement("UPDATE cars SET availability='AVAILABLE' WHERE car_id=?");
            ps2.setInt(1, carId);
            ps2.executeUpdate();

            con.commit();
            status = true;

        } catch (Exception e) {
            try { if (con != null) con.rollback(); } catch (Exception ex) {}
            e.printStackTrace();
        }
        return status;
    }

    /* ================= ADMIN COUNT ================= */
    public int countBookings() {
        int count = 0;
        try {
            Connection con = DBConnection.getConnection();
            ResultSet rs = con.prepareStatement(
                "SELECT COUNT(*) FROM bookings").executeQuery();
            if (rs.next())
                count = rs.getInt(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    /* ================= ADMIN ALL BOOKINGS ================= */
    public List<Booking> getAllBookings() {
        List<Booking> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            ResultSet rs = con.prepareStatement(
                "SELECT * FROM bookings ORDER BY booking_id DESC").executeQuery();

            while (rs.next()) {
                Booking b = new Booking();
                b.setBookingId(rs.getInt("booking_id"));
                b.setCarId(rs.getInt("car_id"));
                b.setConsumerId(rs.getInt("consumer_id"));
                b.setStartDate(rs.getString("start_date"));
                b.setEndDate(rs.getString("end_date"));
                b.setTotalPrice(rs.getDouble("total_price"));
                b.setStatus(rs.getString("status"));
                list.add(b);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
