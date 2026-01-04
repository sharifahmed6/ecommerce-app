import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';

import '../controllers/analytics_screen_controller.dart';

class AnalyticsScreenView extends GetView<AnalyticsScreenController> {
  const AnalyticsScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: TextTitleSmall(
          text: 'Analytics',
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
        actions: [
          Obx(
            () => Container(
              margin: EdgeInsets.only(right: 16),
              child: PopupMenuButton<String>(
                offset: Offset(0, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextTitleSmall(
                        text: controller.selectedDays.value,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(width: 6.w),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.black87,
                        size: 20.sp,
                      ),
                    ],
                  ),
                ),
                onSelected: (value) {
                  controller.changeDays(value);
                },
                itemBuilder: (BuildContext context) {
                  return controller.dayOptions.map((String option) {
                    return PopupMenuItem<String>(
                      value: option,
                      child: Row(
                        children: [
                          if (controller.selectedDays.value == option)
                            Icon(Icons.check, color: Colors.blue, size: 20.sp),
                          if (controller.selectedDays.value == option)
                            SizedBox(width: 8.w),
                          Text(
                            option,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight:
                                  controller.selectedDays.value == option
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: controller.selectedDays.value == option
                                  ? Colors.blue
                                  : Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList();
                },
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Metric Cards Row
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      image: SvgPicture.asset(
                        'assets/images/total_revenue.svg',
                      ),
                      iconColor: Colors.blue,
                      iconBg: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                      label: 'Total Revenue',
                      value:
                          '\$${controller.totalRevenue.value.toStringAsFixed(2)}',
                      change: '${controller.revenueChange.value.toInt()}%',
                      isPositive: true,
                    ),
                  ),
                  SizedBox(width: 12..w),
                  Expanded(
                    child: _buildMetricCard(
                      image: SvgPicture.asset('assets/images/total_orders.svg'),
                      iconColor: Colors.blue,
                      iconBg: Color(0xff0052FF).withAlpha((2.56 * 10).toInt()),
                      label: 'Total Orders',
                      value: '${controller.totalOrders.value}',
                      change: '+${controller.ordersChange.value.toInt()}%',
                      isPositive: true,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Sales Overview Card
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextTitleSmall(
                        text: 'Sales Overview',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                      TextTitleSmall(text: 'Mon-Sun', color: Color(0xff636F85)),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  TextTitleSmall(
                    text:
                        '\$${controller.salesOverview.value.toStringAsFixed(0)}',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                  TextTitleSmall(
                    text:
                        'Average daily sales \$${controller.avgDailySales.value.toStringAsFixed(0)}',
                    color: Color(0xff636F85),
                  ),
                  SizedBox(height: 20.h),
                  // Chart
                  SizedBox(
                    height: 180,
                    child: Obx(
                      () => BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: 70,
                          barTouchData: BarTouchData(
                            enabled: true,
                            touchTooltipData: BarTouchTooltipData(
                              getTooltipColor: (BarChartGroupData barGroup) {
                                return Colors.white;
                              },
                              tooltipPadding: EdgeInsets.symmetric(
                                horizontal: 6.h,
                                vertical: 6.w,
                              ),
                              tooltipMargin: 8,
                              getTooltipItem:
                                  (group, groupIndex, rod, rodIndex) {
                                    return BarTooltipItem(
                                      '${rod.toY.toInt()}\nTotal Sell',
                                      TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    );
                                  },
                            ),
                          ),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  const days = [
                                    'S',
                                    'M',
                                    'T',
                                    'W',
                                    'T',
                                    'F',
                                    'S',
                                  ];
                                  if (value.toInt() >= 0 &&
                                      value.toInt() < days.length) {
                                    return Padding(
                                      padding: EdgeInsets.only(top: 8),
                                      child: Text(
                                        days[value.toInt()],
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 11,
                                        ),
                                      ),
                                    );
                                  }
                                  return Text('');
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                reservedSize: 28,
                                getTitlesWidget: (value, meta) {
                                  if (value % 20 == 0) {
                                    return Text(
                                      '${value.toInt()}',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 11,
                                      ),
                                    );
                                  }
                                  return Text('');
                                },
                              ),
                            ),
                            topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                          ),
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            horizontalInterval: 20,
                            getDrawingHorizontalLine: (value) {
                              return FlLine(
                                color: Colors.grey[200],
                                strokeWidth: 1,
                              );
                            },
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: List.generate(
                            controller.salesData.length,
                            (index) => BarChartGroupData(
                              x: index,
                              barRods: [
                                BarChartRodData(
                                  toY: controller.salesData[index],
                                  color: Colors.white,
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xff0052FF),
                                      Color(0xff8EC5FF),
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                  width: 30.w,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Order Trends Card
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextTitleSmall(
                    text: 'Order Trends',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: _buildOrderTrendItem(
                          icon: Icons.person_add_outlined,
                          iconColor: Colors.blue,
                          iconBg: Colors.blue[50]!,
                          value: '${controller.newBuyers.value}',
                          label: 'New Buyers',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: _buildOrderTrendItem(
                          icon: Icons.shopping_cart_outlined,
                          iconColor: Colors.blue,
                          iconBg: Colors.blue[50]!,
                          value: '${controller.yesterdayOrders.value} Orders',
                          label: 'Yesterday',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required Widget image,
    required Color iconColor,
    required Color iconBg,
    required String label,
    required String value,
    required String change,
    required bool isPositive,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff373737).withAlpha((2.56 * 4).toInt()),
            blurRadius: 25,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: image,
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Color(0xff34A853).withAlpha((2.56 * 20).toInt()),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset('assets/images/sells_Increase.svg'),
                    TextTitleSmall(
                      text: change,
                      color: Color(0xff34A853),
                      fontSize: 12,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderTrendItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String value,
    required String label,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: SvgPicture.asset(
            'assets/images/order_trends.svg',
            color: iconColor,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextTitleSmall(
                text: value,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              TextTitleSmall(text: label, color: Color(0xff636F85)),
            ],
          ),
        ),
      ],
    );
  }
}
