
package in.kit.wad.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import in.kit.wad.model.Consumer;
import in.kit.wad.util.DBUtil;

public class ConsumerDAO {

    // Save one consumer record
    public void insertConsumer(Consumer c) throws SQLException {

        String sql = "INSERT INTO electricity_consumer "
                + "(consumer_no, units, tariff, bill_month, amount) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getConsumerNo());
            ps.setInt(2, c.getUnits());
            ps.setDouble(3, c.getTariff());
            ps.setString(4, c.getBillMonth());
            ps.setDouble(5, c.getAmount());

            ps.executeUpdate();
        }
    }

    // Retrieve all consumer records
    public List<Consumer> getAllConsumers() throws SQLException {

        List<Consumer> consumers = new ArrayList<>();

        String sql = "SELECT * FROM electricity_consumer ORDER BY id";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Consumer c = new Consumer();

                c.setId(rs.getInt("id"));
                c.setConsumerNo(rs.getString("consumer_no"));
                c.setUnits(rs.getInt("units"));
                c.setTariff(rs.getDouble("tariff"));
                c.setBillMonth(rs.getString("bill_month"));
                c.setAmount(rs.getDouble("amount"));

                consumers.add(c);
            }
        }

        return consumers;
    }
}
