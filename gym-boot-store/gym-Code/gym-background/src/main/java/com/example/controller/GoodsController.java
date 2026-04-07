package com.example.controller;

import com.example.common.Result;
import com.example.entity.Orders;
import com.example.entity.Type;
import com.example.entity.dto.GoodsDto;
import com.example.entity.dto.ResponseDto;
import com.example.entity.vo.EcharsGoodsMoneyVo;
import com.example.entity.vo.EcharsGoodsVo;
import com.example.entity.Goods;
import com.example.entity.vo.RemmonedVo;
import com.example.service.GoodsService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 分类信息表前端操作接口
 **/
@RestController
@RequestMapping("/goods")
public class GoodsController {

    @Resource
    private GoodsService goodsService;

    /**
     * 新增
     */
    @PostMapping("/add")
    public Result add(@RequestBody Goods goods) {
        goodsService.add(goods);
        return Result.success();
    }

    /**
     * 删除
     */
    @DeleteMapping("/delete/{id}")
    public Result deleteById(@PathVariable Integer id) {
        goodsService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/delete/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        goodsService.deleteBatch(ids);
        return Result.success();
    }

    /**
     * 修改
     */
    @PutMapping("/update")
    public Result updateById(@RequestBody Goods goods) {
        goodsService.updateById(goods);
        return Result.success();
    }

    /**
     * 根据ID查询
     */
    @GetMapping("/selectById")
    public Result selectById(@RequestParam Integer id, @RequestParam(required = false, defaultValue = "0") Integer num) {
        Goods goods = goodsService.selectById(id);
        if (num != 0) {
            if (goods.getGoodNumber() < num) {
                return Result.error("400", goods.getName() + "库存不足");
            }
        }
        return Result.success(goods);
    }

    @GetMapping("/selectTop15")
    public Result selectTop15() {
        List<Goods> list = goodsService.selectTop15();
        return Result.success(list);
    }

    /**
     * 查询所有
     */
    @GetMapping("/selectAll")
    public Result selectAll(Goods goods) {
        List<Goods> list = goodsService.selectAll(goods);
        return Result.success(list);
    }

    @GetMapping("/selectByTypeId")
    public Result selectByTypeId(@RequestParam Integer id) {
        List<Goods> list = goodsService.selectByTypeId(id);
        return Result.success(list);
    }

    @GetMapping("/selectByName")
    public Result selectByName(@RequestParam String name) {
        List<Goods> list = goodsService.selectByName(name);
        return Result.success(list);
    }

    @GetMapping("/selectByBusinessId")
    public Result selectByBusinessId(@RequestParam Integer id) {
        List<Goods> list = goodsService.selectByBusinessId(id);
        return Result.success(list);
    }

    @GetMapping("/recommend")
    public Result recommend() {
        List<Goods> list = goodsService.recommend();
        return Result.success(list);
    }

    /**
     * 分页查询
     */
    @GetMapping("/selectPage")
    public Result selectPage(Goods goods,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<Goods> page = goodsService.selectPage(goods, pageNum, pageSize);
        page.getList().forEach(System.out::println);
        return Result.success(page);
    }

    @GetMapping("/selectNumber")
    public Result selectNumber() {
        List<Goods> goods = goodsService.selectAll(null);
        List<Goods> goodsList = goods.stream().filter(good -> good.getGoodNumber() < 100).collect(Collectors.toList());
        return Result.success(goodsList);
    }

    @GetMapping("/selectAllEchars/{id}")
    public Result selectAllEchars(@PathVariable Integer id) {
        List<Goods> goods = goodsService.selectAllEchars(id);
        List<EcharsGoodsVo> list = new ArrayList<>();
        for (Goods good : goods) {
            EcharsGoodsVo echarsGoodsVo = new EcharsGoodsVo();
            echarsGoodsVo.setGoodsName(good.getName());
            echarsGoodsVo.setCount(good.getCount());
            list.add(echarsGoodsVo);
        }

        return Result.success(list);
    }

    @GetMapping("/selectAllEcharsMoney/{id}")
    public Result selectAllEcharsMoney(@PathVariable Integer id) {
        //List<Goods> goods = goodsService.selectAllEchars(id);
        List<RemmonedVo> selecta = goodsService.selecta(id);
        List<EcharsGoodsMoneyVo> list = new ArrayList<>();
        for (RemmonedVo good : selecta) {
            EcharsGoodsMoneyVo echarsGoodsMoneyVo = new EcharsGoodsMoneyVo();
            echarsGoodsMoneyVo.setGoodsName(good.getClassification());

            echarsGoodsMoneyVo.setPrice(good.getPrice());
            list.add(echarsGoodsMoneyVo);
        }

        return Result.success(list);
    }

    @GetMapping("selectRemmoned")
    public Result selectRemmoned() {

        List<RemmonedVo> orders = goodsService.selectAllOrders();
        List<ResponseDto> responseDtos = new ArrayList<>();
        GoodsDto goodsDto = new GoodsDto();
        List<String> dateTime = new ArrayList<>();
        List<String> names = new ArrayList<>();
        for (RemmonedVo order : orders) {

            ResponseDto responseDto = new ResponseDto();
            responseDto.setName(order.getClassification());
            names.add(order.getClassification());

            List<Integer> integers = new ArrayList<>();
            for (int i = 0; i < orders.size(); i++) {
                if(order.getClassification().equals(orders.get(i).getClassification())){
                        integers.add(orders.get(i).getPrice());
                        dateTime.add(order.getTimeDate());
                }
            }
            Integer[] array = integers.toArray(new Integer[0]);
            responseDto.setData(array);
            responseDtos.add(responseDto);
        }
        // 根据name去重
        List<ResponseDto> collect = responseDtos.stream().collect(
                Collectors.collectingAndThen(
                        Collectors.toCollection(() -> new TreeSet<>(Comparator.comparing(ResponseDto::getName))), ArrayList::new)
        );
        Collections.reverse(collect);
        goodsDto.setName(names);

        goodsDto.setResponseDto(collect);
        // 使用 Stream API 进行去重
        List<String> uniqueDateTime = dateTime.stream()
                .distinct()
                .collect(Collectors.toList());
        System.out.println("日期长度"+uniqueDateTime.size());

        goodsDto.setDateTime(uniqueDateTime);
        return Result.success(goodsDto);
    }

    @GetMapping("selectRemmoneds")
    public Result selectRemmoneds(){
        List<RemmonedVo> remmonedVos = goodsService.selectAllType();

        return Result.success(remmonedVos);
    }

}