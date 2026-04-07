package com.example.entity.dto;

/**
 * @author metal
 * @date 2023-12-09 13:22
 * @DESCRIPTION
 */
public class ResponseDto {
    private String name;
    private String type="line";

    private String stack="Total";

    private Integer[] data;



    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getStack() {
        return stack;
    }

    public void setStack(String stack) {
        this.stack = stack;
    }

    public Integer[] getData() {
        return data;
    }

    public void setData(Integer[] data) {
        this.data = data;
    }
}
