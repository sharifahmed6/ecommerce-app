import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:mhd221_app/app/core/common/custom_button.dart';
import 'package:mhd221_app/app/core/common/text_title_small.dart';
import 'package:mhd221_app/app/routes/app_pages.dart';
import '../controllers/home_controller.dart';
import '../widget/product_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: screenHeight * 0.36,
              decoration: BoxDecoration(
                color: Color(0xff0D47FF),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28.r),
                  bottomRight: Radius.circular(28.r),
                ),
              ),
              child: _header(),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.25,
                left: 16.w,
                right: 16.w,
              ),
              child: _dashboardGrid(),
            ),
            SizedBox(
              height: screenHeight * 1.411,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextTitleSmall(
                      text: 'Top Selling Products',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff000000),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(
                          color: Color(
                            0xff000000,
                          ).withAlpha((2.56 * 5).toInt()),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextTitleSmall(
                            text: 'View All',
                            fontSize: 12,
                            color: Color(0xff636F85),
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 12.sp,
                            color: Color(0xff000000),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: screenHeight * 0.75),
              child: SizedBox(
                height: 280,
                child: PageView.builder(
                  padEnds: false,
                  controller: PageController(viewportFraction: 0.75),
                  itemCount: controller.products.length,
                  onPageChanged: controller.onPageChanged,
                  itemBuilder: (context, index) {
                    final product = controller.products[index];

                    return Container(
                      padding: EdgeInsets.zero,
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// IMAGE + SOLD BADGE
                          Stack(
                            children: [
                              Container(
                                margin: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xffF8F9FA),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xffF3F4F6),
                                  ),
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Image.asset(
                                      product['image'],
                                      height: 125.h,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),

                              /// SOLD BADGE
                              Positioned(
                                top: 12,
                                left: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.orange,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: TextTitleSmall(
                                    text: "${product['sold']} Sold",
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          /// NAME & PRICE
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextTitleSmall(
                                  text: product['name'],
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                ),
                                const SizedBox(height: 6),
                                TextTitleSmall(
                                  text: "\$${product['price']}",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff0052FF),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 1.1,
                left: 16.w,
                right: 16.w,
                bottom: screenHeight * 0.15,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextTitleSmall(
                        text: 'Analytics',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff000000),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 8.h,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xffFFFFFF),
                          borderRadius: BorderRadius.circular(100.r),
                          border: Border.all(
                            color: Color(
                              0xff000000,
                            ).withAlpha((2.56 * 5).toInt()),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextTitleSmall(
                              text: 'View All',
                              fontSize: 12,
                              color: Color(0xff636F85),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 12.sp,
                              color: Color(0xff000000),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 180,
                    child: Obx(
                      () => BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: 70,
                          barTouchData: BarTouchData(enabled: false),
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
                  SizedBox(height: 20.h),
                  TextTitleSmall(
                    text: 'Quick Actions',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 10.h),
                  CustomButton(text: 'Add', icon: Icons.add),
                  SizedBox(height: 10.h),
                  CustomButton(
                    text: 'View All',
                    icon: Icons.arrow_forward_ios_rounded,
                    image: Image.asset('assets/images/viewButtonImage.png'),
                    backgroundColor: Colors.transparent,
                    borderColor: Color(0xffD1D6DB),
                    textColor: Color(0xff1E1E1E),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔝 TOP ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: 42.h,
                    width: 42.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/images/home_screen_logo.svg",
                        height: 20.h,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  const Text(
                    "Hi Good Morning",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      Row(
        children: [
          GestureDetector(
            onTap: () {
              Get.toNamed(Routes.NOTIFICATION_SCREEN);
            },
            child: _circleIconWithBadge(
              child: SvgPicture.asset(
                'assets/images/notification_icon.svg',
                color: Colors.white,
                height: 15.h,
                width: 15.w,
              ),
              badgeText: '4', // example notification count
            ),
          ),
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: () {
              Get.toNamed(Routes.DISCOUNT_LIST_SCREEN);
            },
            child: _circleIconWithBadge(
              child: SvgPicture.asset(
                'assets/images/percent.svg',
                height: 15.h,
                width: 15.w,
                color: Colors.white,
              ),
              badgeText: '3', // example percent badge
            ),
          ),
        ],
      ),
            ],
          ),

          SizedBox(height: 24.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        "Mingo's Store",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: const Color(0xff014AE5),
                        child: const Icon(
                          Icons.edit,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      const Text(
                        "mingofx.store.link",
                        style: TextStyle(color: Colors.white70),
                      ),
                      SizedBox(width: 6.w),
                      CircleAvatar(
                        radius: 12.r,
                        backgroundColor: const Color(0xff014AE5),
                        child: const Icon(
                          Icons.copy,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // ⏱ DROPDOWN
              _hourDropdown(),
            ],
          ),
        ],
      ),
    );
  }

  // ================= DROPDOWN =================
  Widget _hourDropdown() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: const Color(0xff014AE5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xff4D86FF)),
      ),
      child: Obx(
        () => DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: controller.selectedHour.value,
            dropdownColor: Colors.white,
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),

            // 🔓 OPEN → BLACK
            items: controller.hours.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.black,
                    ),
                    SizedBox(width: 6.w),
                    Text(item, style: const TextStyle(color: Colors.black)),
                  ],
                ),
              );
            }).toList(),

            // 🔒 CLOSED → WHITE
            selectedItemBuilder: (context) {
              return controller.hours.map((item) {
                return Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.white,
                    ),
                    SizedBox(width: 6.w),
                    Text(item, style: const TextStyle(color: Colors.white)),
                  ],
                );
              }).toList();
            },

            onChanged: (value) {
              controller.selectedHour.value = value!;
            },
          ),
        ),
      ),
    );
  }

  // ================= DASHBOARD GRID =================
  Widget _dashboardGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 10.h,
      childAspectRatio: 1.1,
      children: [
        ProductCard(
          image: Image.asset('assets/images/home sales icon.png'),
          title: "Total Sales",
          value: "\$500",
          percent: "+2.4%",
        ),
        ProductCard(
          image: Image.asset('assets/images/Buy.png'),
          title: "# of Orders",
          value: "28",
          percent: "+2.4%",
        ),
        ProductCard(
          image: Image.asset('assets/images/store_visit.png'),
          title: "Store Visits",
          value: "58",
          percent: "-2.5%",
          isNegative: true,
        ),
        ProductCard(
          image: Image.asset('assets/images/conversion_rate.png'),
          title: "Conversion Rate",
          value: "4.6%",
          percent: "+2.4%",
        ),
      ],
    );
  }

// ================= HELPERS =================
  Widget _circleIconWithBadge({
    required Widget child,
    String badgeText = '',
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 38.h,
          width: 38.w,
          decoration: BoxDecoration(
            color: const Color(0xff014AE5),
            shape: BoxShape.circle,
            border: Border.all(
              color: Color(0xff2667F2).withAlpha((2.56 * 69).toInt()),
            ),
          ),
          child: Center(child: child),
        ),
        if (badgeText.isNotEmpty)
          Positioned(
            right: -2.w,
            top: -2.h,
            child: Container(
              padding: EdgeInsets.all(2.h),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1),
              ),
              child: Text(
                badgeText,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }

}

// ================= CARD =================
