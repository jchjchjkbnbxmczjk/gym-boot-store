package com.example.entity.dto;

import java.util.List;

/**
 * @author metal
 * @date 2023-12-09 14:45
 * @DESCRIPTION
 */
public class GoodsDto {

    public List<ResponseDto> getResponseDto() {
        return responseDto;
    }

    public void setResponseDto(List<ResponseDto> responseDto) {
        this.responseDto = responseDto;
    }

    private List<ResponseDto> responseDto;

    private List<String> dateTime;

    public List<String> getDateTime() {
        return dateTime;
    }

    public void setDateTime(List<String> dateTime) {
        this.dateTime = dateTime;
    }

    private List<String> name;

    public List<String> getName() {
        return name;
    }

    public void setName(List<String> name) {
        this.name = name;
    }
}
