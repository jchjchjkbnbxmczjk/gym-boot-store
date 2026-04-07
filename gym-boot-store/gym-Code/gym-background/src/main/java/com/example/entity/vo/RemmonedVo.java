package com.example.entity.vo;

import java.util.Date;

/**
 * @author metal
 * @date 2023-12-09 9:10
 * @DESCRIPTION
 */
public class RemmonedVo {

    private String classification;

    private Integer price;

    private String timeDate;

    public String getClassification() {
        return classification;
    }

    public void setClassification(String classification) {
        this.classification = classification;
    }

    public void setPrice(Integer price) {
        this.price = price;
    }

    public Integer getPrice() {
        return price;
    }

    public String getTimeDate() {
        return timeDate;
    }

    public void setTimeDate(String timeDate) {
        this.timeDate = timeDate;
    }

    @Override
    public String toString() {
        return "RemmonedVo{" +
                "classification='" + classification + '\'' +
                ", price=" + price +
                ", timeDate='" + timeDate + '\'' +
                '}';
    }
}
