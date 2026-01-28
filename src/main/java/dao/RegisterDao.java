package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.RegistrationModel;

public class RegisterDao {

    private static final String CHECK_USER =
        "SELECT COUNT(*) FROM registration WHERE userid = ?";

    private static final String INSERT_SQL =
        "INSERT INTO registration (userid, passid, username, address, country, zip, email, sex, language, about) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    public boolean userIdExists(String userId) throws Exception {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(CHECK_USER)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1) > 0;
            }
        }
    }

    public int register(RegistrationModel r) throws Exception {
        if (userIdExists(r.getUserId())) return -1;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_SQL)) {

            String lang = (r.getLanguage() == null) ? "" : String.join(",", r.getLanguage());

            ps.setString(1, r.getUserId());
            ps.setString(2, r.getPassword());
            ps.setString(3, r.getName());
            ps.setString(4, r.getAddress());
            ps.setString(5, r.getCountry());
            ps.setString(6, r.getZip());
            ps.setString(7, r.getEmail());
            ps.setString(8, r.getSex());
            ps.setString(9, lang);
            ps.setString(10, r.getAbout());

            return ps.executeUpdate();
        }
    }
}