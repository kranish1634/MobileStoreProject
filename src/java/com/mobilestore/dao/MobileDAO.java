package com.mobilestore.dao;

import com.mobilestore.model.Mobile;
import java.sql.*;
import java.util.*;

public class MobileDAO {

    public List<Mobile> getAllMobiles() {
        List<Mobile> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM mobiles")) {

            while (rs.next()) {
                Mobile m = new Mobile();
                m.setId(rs.getInt("id"));
                m.setName(rs.getString("name"));
                m.setPrice(rs.getDouble("price"));
                m.setImageUrl(rs.getString("image"));

                // ✅ NEW: Fetch RAM and Storage
                m.setRam(rs.getString("ram"));
                m.setStorage(rs.getString("storage"));

                list.add(m);
            }

        } catch (SQLException e) {
            System.err.println("❌ Error fetching mobile data from DB:");
            e.printStackTrace();
        }

        return list;
    }
}
