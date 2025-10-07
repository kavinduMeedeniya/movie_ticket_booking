package model;

import java.io.Serializable;
import java.util.Date;

public class Offer implements Serializable {
    private int id;
    private String offerTitle;
    private String discountValue;
    private String offerDescription;
    private Date startDate;
    private Date endDate;
    private String image;

    // Constructor
    public Offer(int id, String offerTitle, String discountValue, String offerDescription, Date startDate, Date endDate, String image) {
        this.id = id;
        this.offerTitle = offerTitle;
        this.discountValue = discountValue;
        this.offerDescription = offerDescription;
        this.startDate = startDate;
        this.endDate = endDate;
        this.image = image;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getOfferTitle() { return offerTitle; }
    public void setOfferTitle(String offerTitle) { this.offerTitle = offerTitle; }
    public String getDiscountValue() { return discountValue; }
    public void setDiscountValue(String discountValue) { this.discountValue = discountValue; }
    public String getOfferDescription() { return offerDescription; }
    public void setOfferDescription(String offerDescription) { this.offerDescription = offerDescription; }
    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }
    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
}