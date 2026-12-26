
package in.kit.wad.model;

public class Consumer {

    private int id;
    private String consumerNo;
    private int units;
    private double tariff;
    private String billMonth;
    private double amount;

    public Consumer() {
    }

    public Consumer(String consumerNo, int units,
                    double tariff, String billMonth,
                    double amount) {
        this.consumerNo = consumerNo;
        this.units = units;
        this.tariff = tariff;
        this.billMonth = billMonth;
        this.amount = amount;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getConsumerNo() {
        return consumerNo;
    }

    public void setConsumerNo(String consumerNo) {
        this.consumerNo = consumerNo;
    }

    public int getUnits() {
        return units;
    }

    public void setUnits(int units) {
        this.units = units;
    }

    public double getTariff() {
        return tariff;
    }

    public void setTariff(double tariff) {
        this.tariff = tariff;
    }

    public String getBillMonth() {
        return billMonth;
    }

    public void setBillMonth(String billMonth) {
        this.billMonth = billMonth;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }
}
