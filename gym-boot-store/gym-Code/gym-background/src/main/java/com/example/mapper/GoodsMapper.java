package com.example.mapper;

import com.example.entity.Goods;
import com.example.entity.Orders;
import com.example.entity.Type;
import com.example.entity.vo.RemmonedVo;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * 操作goods相关数据接口
 */
public interface GoodsMapper {

    /**
     * 新增
     */
    int insert(Goods goods);

    /**
     * 删除
     */
    int deleteById(Integer id);

    /**
     * 修改
     */
    int updateById(Goods goods);

    /**
     * 根据ID查询
     */
    Goods selectById(Integer id);

    /**
     * 查询所有
     */
    List<Goods> selectAll(Goods goods);

    @Select("select * from goods order by count desc limit 15")
    List<Goods> selectTop15();

    @Select("select * from goods where type_id = #{id}")
    List<Goods> selectByTypeId(Integer id);

    @Select("select * from goods where business_id = #{id}")
    List<Goods> selectByBusinessId(Integer id);

    @Select("select * from goods where name like concat('%', #{name}, '%')")
    List<Goods> selectByName(String name);

    @Select("select * FROM goods where business_id = #{id}")
    List<Goods> selectAllEchars(Integer id);

    @Select("SELECT t.`name` AS classification, SUM(o.price) AS price, DATE(o.update_time) AS timeDate FROM orders o JOIN goods p ON o.goods_id = p.id JOIN type t ON p.type_id = t.id WHERE o.`status` IN ('已完成', '已评论') GROUP BY t.`name`, DATE(o.update_time)")
    List<RemmonedVo> selectAllOrders();
    @Select("SELECT t.`name` AS classification, SUM(o.price) AS price FROM orders o JOIN goods p ON o.goods_id = p.id JOIN type t ON p.type_id = t.id WHERE o.`status` IN ('已完成', '已评论') GROUP BY t.`name`")
    List<RemmonedVo> selectAllTypes();
    @Select("SELECT p.`name` AS classification, SUM(o.price) AS price FROM orders o JOIN goods p ON o.goods_id = p.id JOIN type t ON p.type_id = t.id WHERE o.`status` IN ('已完成', '已评论') AND p.business_id = #{id} GROUP BY p.`name`")
    List<RemmonedVo> selecta(Integer id);
}
