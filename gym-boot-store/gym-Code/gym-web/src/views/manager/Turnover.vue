<template>
  <div class="dashboard">
    <el-row :gutter="20">
      <el-col :span="24" v-if="user.role === 'BUSINESS'">
        <el-card shadow="hover" class="chart-card">

          <div id="main" class="chart"></div>
        </el-card>
        <el-card shadow="hover" class="chart-card">

          <div id="ges" class="chart"></div>
        </el-card>
      </el-col>

      <el-col :span="24" v-if="user.role === 'ADMIN'">
        <el-card shadow="hover" class="chart-card">
          <div class="date-picker-container">
            <el-date-picker v-model="value1" type="daterange" range-separator="至" start-placeholder="开始日期"
              end-placeholder="结束日期" class="date-picker"></el-date-picker>
          </div>
          <div class="chart-header">类别销售情况</div>
          <div id="getup" class="chart"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import * as echarts from "echarts";

export default {
  name: "Turnover",
  data() {
    return {
      user: JSON.parse(localStorage.getItem("xm-user") || "{}"),
      echartsData: [],
      echartsTwo: [],
      echartsThree: [],
      value1: "",
    };
  },
  created() {
    this.getHistoframData();
    this.getPieData();
    this.getLineChart();
  },
  mounted() {
    this.$nextTick(() => {
      if (this.user.role === "BUSINESS") {
        this.initBarChart();
        this.initPieChart();
      }
      if (this.user.role === "ADMIN") {
        this.initLineChart();
      }
    });
  },
  methods: {
    initBarChart() {
      const chartDom = document.getElementById("main");
      this.myChart = echarts.init(chartDom);
      this.myChart.setOption({
        title: {
          text: "销量数据统计",
          left: "center",
        },
        xAxis: {
          type: "category",
          data: [],
        },
        yAxis: {
          type: "value",
        },
        tooltip: {
          trigger: "item",
        },
        legend: {
          orient: "horizontal",
          bottom: "0",
        },
        series: [
          {
            data: [],
            type: "bar",
            showBackground: true,
            backgroundStyle: {
              color: "rgba(180, 180, 180, 0.2)",
            },
          },
        ],
      });
    },
    initPieChart() {
      const chartDomTwo = document.getElementById("ges");
      this.myChartss = echarts.init(chartDomTwo);
      this.myChartss.setOption({
        title: {
          text: "商品销量金额统计",
          left: "center",
        },
        tooltip: {
          trigger: "item",
        },
        legend: {
          top: "5%",
          left: "center",
          orient: "horizontal",
        },
        series: [
          {
            name: "商品销售金额",
            type: "pie",
            radius: ["40%", "70%"],
            avoidLabelOverlap: false,
            itemStyle: {
              borderRadius: 10,
              borderColor: "#fff",
              borderWidth: 2,
            },
            label: {
              show: false,
              position: "center",
            },
            legend: {
              top: "5%",
              left: "center",
              orient: "horizontal",
            },
            emphasis: {
              label: {
                show: true,
                fontSize: "20",
                fontWeight: "bold",
              },
            },
            labelLine: {
              show: false,
            },
            data: [],
          },
        ],
      });
    },
    initLineChart() {
      this.myChartThree = echarts.init(document.getElementById("getup"));
      this.myChartThree.setOption({
        title: {
          text: "类别销售情况",
          left: "center",
        },
        xAxis: {
          type: "category",
          data: [],
        },
        yAxis: {
          type: "value",
        },
        series: [
          {
            data: [],
            type: "line",
            showBackground: true,
            backgroundStyle: {
              color: "rgba(120, 560, 180, 0.2)",
            },
          },
        ],
        tooltip: {
          trigger: "item",
        },
      });
    },
    getHistoframData() {
      this.$request.get("/goods/selectAllEchars/" + this.user.id).then((res) => {
        this.echartsData = res.data;
        if (this.user.role === "BUSINESS") {
          this.myChart.setOption({
            xAxis: {
              data: this.echartsData.map((item) => item.goodsName),
            },
            series: {
              data: this.echartsData.map((item) => item.count),
            },
            title: {
              subtext:
                "商品销量总数为：" +
                this.echartsData.reduce((accumulator, item) => {
                  return accumulator + item.count;
                }, 0),
            },
          });
        }
      });
    },
    getPieData() {
      this.$request.get("/goods/selectAllEcharsMoney/" + this.user.id).then((res) => {
        this.echartsTwo = res.data;
        if (this.user.role === "BUSINESS") {
          this.myChartss.setOption({
            series: {
              data: this.echartsTwo.map((item) => ({
                value: item.price,
                name: item.goodsName,
              })),
            },
            title: {
              subtext:
                "商品销量金额总数为：" +
                this.echartsTwo.reduce((accumulator, item) => {
                  return accumulator + item.price;
                }, 0),
            },
          });
        }
      });
    },
    getLineChart() {
      this.$request.get("/goods/selectRemmoneds/").then((res) => {
        this.echartsThree = res.data;
        if (this.user.role === "ADMIN") {
          this.myChartThree.setOption({
            xAxis: {
              data: this.echartsThree.map((item) => item.classification),
            },
            series: {
              data: this.echartsThree.map((item) => item.price),
            },
            title: {
              subtext:
                "商品销量总数为：" +
                this.echartsThree.reduce((accumulator, item) => {
                  return accumulator + item.price;
                }, 0),
            },
          });
        }
      });
    },
  },
};
</script>

<style scoped>
.dashboard {
  padding: 20px;
  background-color: #f5f5f5;
}

.chart-card {
  background-color: #fff;
  padding: 20px;
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
  margin-bottom: 20px;
}

.chart {
  width: 100%;
  height: 500px;
}

.chart-header {
  font-size: 18px;
  font-weight: bold;
  text-align: center;
  margin-bottom: 20px;
}

.date-picker-container {
  display: flex;
  justify-content: center;
  margin-bottom: 20px;
}

.date-picker {
  width: 300px;
}
</style>
