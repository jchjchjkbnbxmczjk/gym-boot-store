package com.example.controller;

import com.example.common.Result;
import com.example.entity.Cart;
import com.example.entity.Goods;
import com.example.entity.Orders;
import com.example.service.GoodsService;
import com.example.service.OrdersService;
import com.github.pagehelper.PageInfo;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 购物车前端操作接口
 **/
@RestController
@RequestMapping("/orders")
public class OrdersController {

    @Resource
    private OrdersService ordersService;

    @Resource
    private GoodsService goodsService;

    /**
     * 新增
     */
    @PostMapping("/add")
    public Result add(@RequestBody Orders orders) {
        System.out.println(orders.getCartData());
        for (Cart cartDatum : orders.getCartData()) {

            Integer goodsId = cartDatum.getGoodsId();
            Goods goods = goodsService.selectById(goodsId);
            if(goods.getGoodNumber()<cartDatum.getNum()){
                return Result.error("400","商品库存不足");
            }
            goods.setCount(goods.getCount()+cartDatum.getNum());
            goods.setGoodNumber(goods.getGoodNumber()-cartDatum.getNum());
            goodsService.updateById(goods);
        }
        ordersService.add(orders);
        return Result.success();
    }

    /**
     * 删除
     */
    @DeleteMapping("/delete/{id}")
    public Result deleteById(@PathVariable Integer id) {
        Orders orders = ordersService.selectById(id);
        Goods goods = goodsService.selectById(orders.getGoodsId());
        goods.setCount(goods.getCount()-orders.getNum());
        goodsService.updateById(goods);
        ordersService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/delete/batch")
    public Result deleteBatch(@RequestBody List<Integer> ids) {
        for (Integer id : ids) {

        }
        ordersService.deleteBatch(ids);
        return Result.success();
    }

    /**
     * 修改
     */
    @PutMapping("/update")
    public Result updateById(@RequestBody Orders orders) {


        ordersService.updateById(orders);
        if(orders.getStatus().equals("已取消")||orders.getStatus().equals("已退货")){
                Goods goods = goodsService.selectById(orders.getGoodsId());
                goods.setGoodNumber(goods.getGoodNumber()+orders.getNum());
                goods.setCount(goods.getCount()-orders.getNum());
                goodsService.updateById(goods);

        }
        return Result.success();
    }

    /**
     * 根据ID查询
     */
    @GetMapping("/selectById/{id}")
    public Result selectById(@PathVariable Integer id) {
        Orders orders = ordersService.selectById(id);
        return Result.success(orders);
    }

    /**
     * 查询所有
     */
    @GetMapping("/selectAll")
    public Result selectAll(Orders orders ) {
        List<Orders> list = ordersService.selectAll(orders);
        return Result.success(list);
    }

    /**
     * 分页查询
     */
    @GetMapping("/selectPage")
    public Result selectPage(Orders orders,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<Orders> page = ordersService.selectPage(orders, pageNum, pageSize);
        return Result.success(page);
    }

}