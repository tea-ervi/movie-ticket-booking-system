package org.example;

import java.sql.*;

// Table: movie (movie_id, title, release_date, duration, language, subtitles, poster_url, description, is_active, rating_id)

public class Main {

    private static final String URL      = "jdbc:postgresql://localhost:5432/movie_ticket_booking_system";
    private static final String USER     = "postgres";
    private static final String PASSWORD = "789543";

    public static void main(String[] args) {
        try (Connection conn = DriverManager.getConnection(URL, USER, PASSWORD)) {

            if (conn != null)
                System.out.println("Connected to the database!\n");
            else {
                System.out.println("Connection attempt failed!");
                return;
            }


            //CREATE
            System.out.println("=== CREATE ===");
            addNewMovie(conn, 4, "The Amazing Digital Circus", "2026-06-06", 120, "english", true, "https://example.com/posters/tadc.jpg", "This episode, along with the previous installment titled Hjsakldfhl, will be combined into a feature-length film.", false, 2);

            //READ (all)
            System.out.println("\n=== READ (all) ===");
            readAllMovies(conn);

            //READ (single)
            System.out.println("\n=== READ (by ID) ===");
            readMovieById(conn, 4);

            //UPDATE
            System.out.println("\n=== UPDATE ===");
            updateMovie(conn, 4, true);


            //READ after update
            System.out.println("\n=== READ after UPDATE ===");
            readMovieById(conn, 4);

            //DELETE
            System.out.println("\n=== DELETE ===");
            deleteMovie(conn, 4);


            //Confirm deletion
            System.out.println("\n=== READ after DELETE ===");
            readMovieById(conn, 4);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // ── CREATE ────────────────────────────────────────────────────────────────
    public static void addNewMovie(Connection conn,
                                    int MovieID,
                                    String MovieTitle,
                                    String MovieReleaseDate,
                                    int MovieDuration,
                                    String MovieLanguage,
                                    boolean MovieSubtitles,
                                    String MoviePosterUrl,
                                    String MovieDescription,
                                    boolean MovieIsActive,
                                    int MovieRatingID) throws SQLException {

        String sql = "INSERT INTO movie (\"movie_id\", \"title\", \"release_date\", \"duration\", \"language\",\"subtitles\", \"poster_url\", \"description\", \"is_active\", \"rating_id\") "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, MovieID);
            pstmt.setString(2, MovieTitle);
            java.sql.Date MovieSqlDate = java.sql.Date.valueOf(MovieReleaseDate);
            pstmt.setDate(3, MovieSqlDate);
            pstmt.setInt(4, MovieDuration);
            pstmt.setString(5, MovieLanguage);
            pstmt.setBoolean(6, MovieSubtitles);
            pstmt.setString(7, MoviePosterUrl);
            pstmt.setString(8, MovieDescription);
            pstmt.setBoolean(9, MovieIsActive);
            pstmt.setInt(10, MovieRatingID);

            int rowsAffected = pstmt.executeUpdate();
            System.out.println("Inserted " + rowsAffected + " row(s). MovieID: " + MovieID);
        }
    }

    // ── READ (all) ────────────────────────────────────────────────────────────
    public static void readAllMovies(Connection conn) throws SQLException {

        String sql = "SELECT \"movie_id\", \"title\", \"release_date\", \"duration\", \"language\",\"subtitles\", \"poster_url\", \"description\", \"is_active\", \"rating_id\" FROM movie";

        try (Statement stmt = conn.createStatement();
             ResultSet rs   = stmt.executeQuery(sql)) {

            int count = 0;
            while (rs.next()) {
                printMovie(rs);
                count++;
            }
            System.out.println("Total rows: " + count);
        }
    }

    // ── READ (single) ─────────────────────────────────────────────────────────
    public static void readMovieById(Connection conn, int MovieID) throws SQLException {

        String sql = "SELECT \"movie_id\", \"title\", \"release_date\", \"duration\", \"language\",\"subtitles\", \"poster_url\", \"description\", \"is_active\", \"rating_id\" "
                + "FROM movie WHERE \"movie_id\" = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, MovieID);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next())
                    printMovie(rs);
                else
                    System.out.println("No movie found with ID: " + MovieID);
            }
        }
    }

    // ── UPDATE ────────────────────────────────────────────────────────────────
    public static void updateMovie(Connection conn,
                                    int MovieID,
                                    boolean MovieIsActive) throws SQLException {

        String sql = "UPDATE movie "
                + "SET \"is_active\" = ? "
                + "WHERE \"movie_id\" = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBoolean(1, MovieIsActive);
            pstmt.setInt(2, MovieID);

            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0)
                System.out.println("Updated MovieID: " + MovieID);
            else
                System.out.println("No movie found with ID: " + MovieID);
        }
    }

    // ── DELETE ────────────────────────────────────────────────────────────────
    public static void deleteMovie(Connection conn, int MovieID) throws SQLException {

        String sql = "DELETE FROM movie WHERE \"movie_id\" = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, MovieID);

            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0)
                System.out.println("Deleted MovieID: " + MovieID);
            else
                System.out.println("No movie found with ID: " + MovieID);
        }
    }

    // ── Helper ────────────────────────────────────────────────────────────────
    private static void printMovie(ResultSet rs) throws SQLException {
        System.out.printf("ID: %-4d | Title: %-20s | Release: %-10s | Dur: %-3d min | Lang: %-8s | Sub: %-5b | Active: %-5b | Rate_ID: %-2d | Poster: %s%n",
                rs.getInt("movie_id"),
                rs.getString("title"),
                rs.getDate("release_date"),
                rs.getInt("duration"),
                rs.getString("language"),
                rs.getBoolean("subtitles"),
                rs.getBoolean("is_active"),
                rs.getInt("rating_id"),
                rs.getString("poster_url"));
    }
}