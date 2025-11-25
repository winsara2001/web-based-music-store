package com.example.demo.service;

import com.example.demo.model.Songs;
import com.example.demo.model.User;
import org.springframework.stereotype.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@Service
public class BrowseService {
    public List<Songs> search(String query) {
        String sql = "SELECT MID, Title, Artist, Band, Price FROM Music WHERE Title LIKE ?";
        List<Songs> songs = new ArrayList<>();

        try (Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, "%" + query + "%");
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Songs song = new Songs(rs.getInt("MID"), rs.getString("Title"), rs.getString("Artist"), rs.getString("Band"), rs.getInt("Price"));
                songs.add(song);
            }
            return songs;
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<Songs> searchArtist(String query) {
        String sql = "SELECT MID, Title, Artist, Band, Price FROM Music WHERE Artist LIKE ?";
        List<Songs> songs = new ArrayList<>();

        try (Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, "%" + query + "%");
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Songs song = new Songs(rs.getInt("MID"), rs.getString("Title"), rs.getString("Artist"), rs.getString("Band"), rs.getInt("Price"));
                songs.add(song);
            }
            return songs;
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<Songs> getAllList() {
        String sql = "SELECT MID, Title, Artist, Band, Price FROM Music";
        List<Songs> songs = new ArrayList<>();

        try (Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)) {
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Songs song = new Songs(rs.getInt("MID"), rs.getString("Title"), rs.getString("Artist"), rs.getString("Band"), rs.getInt("Price"));
                songs.add(song);
            }
            return songs;
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public void addWishList(int id, int mid){
        String sql = "INSERT INTO WishList (ID, MID) VALUES (?,?)";
        try(Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)){
            stmt.setInt(1, id);
            stmt.setInt(2, mid);
            stmt.execute();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Songs> getWishList(int id){
        String sql = "SELECT m.MID, m.Title, m.Artist, m.Band,m.Price, w.Message FROM WishList w, Music m WHERE w.MID = m.MID AND w.ID = ?";
        List<Songs> songs = new ArrayList<>();

        try (Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Songs song = new Songs(rs.getInt("MID"), rs.getString("Title"), rs.getString("Artist"), rs.getString("Band"), rs.getInt("Price"));
                song.setComment(rs.getString("Message"));
                System.out.println("Wishlist message: " + rs.getString("Message"));
                songs.add(song);
            }
            return songs;
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public void removeWishList(int id, int mid){
        String sql = "DELETE FROM WishList WHERE ID = ? AND MID = ?";
        try (Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql);) {
            stmt.setInt(1, id);
            stmt.setInt(2, mid);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteUserFromWishlist(User user){
        String sql = "DELETE FROM WishList WHERE ID = ?";
        try(Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)){
            stmt.setInt(1, user.getId());

            stmt.executeUpdate();
        } catch (SQLException e){
            e.printStackTrace();
        }
    }

    public void updateMessage(int id, int mid, String message) throws SQLException{
        String sql = "UPDATE WishList SET Message = ? WHERE ID = ? AND MID = ?";
        try(Connection connection = DBUtil.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)){
            stmt.setString(1, message);
            stmt.setInt(2, id);
            stmt.setInt(3, mid);

            stmt.executeUpdate();
        }
    }

}
