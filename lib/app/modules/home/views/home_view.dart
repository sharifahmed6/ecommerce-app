import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F5F9),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              height: 230.h,
              decoration:  BoxDecoration(
                color: Color(0xff0D47FF),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28.r),
                  bottomRight: Radius.circular(28.r),
                ),
              ),
              child: _header(),
            ),

            // ⬜ WHITE DASHBOARD CARDS
            Padding(
              padding: EdgeInsets.only(top: 160.h),
              child: _dashboardGrid(),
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
                  _circleIcon(Icons.notifications_none_outlined),
                  SizedBox(width: 10.w),
                  _circleIcon(Icons.settings),
                ],
              )
            ],
          ),

          SizedBox(height: 24.h),

          // 🏪 STORE INFO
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
                        child: const Icon(Icons.edit,
                            size: 14, color: Colors.white),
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
                        child: const Icon(Icons.copy,
                            size: 14, color: Colors.white),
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
            icon: const Icon(Icons.keyboard_arrow_down,
                color: Colors.white),

            // 🔓 OPEN → BLACK
            items: controller.hours.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Row(
                  children: [
                    const Icon(Icons.access_time,
                        size: 16, color: Colors.black),
                    SizedBox(width: 6.w),
                    Text(item,
                        style: const TextStyle(color: Colors.black)),
                  ],
                ),
              );
            }).toList(),

            // 🔒 CLOSED → WHITE
            selectedItemBuilder: (context) {
              return controller.hours.map((item) {
                return Row(
                  children: [
                    const Icon(Icons.access_time,
                        size: 16, color: Colors.white),
                    SizedBox(width: 6.w),
                    Text(item,
                        style: const TextStyle(color: Colors.white)),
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
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 1.1,
        children: [
          _StatCard(
            image: Image.asset('assets/images/home sales icon.png'),
              title: "Total Sales", value: "\$500", percent: "+2.4%"),
          _StatCard(
              image: Image.asset('assets/images/Buy.png'),
              title: "# of Orders", value: "28", percent: "+2.4%"),
          _StatCard(
            image: Image.asset('assets/images/store_visit.png'),
              title: "Store Visits", value: "58", percent: "-2.5%",
              isNegative: true),
          _StatCard(
            image: Image.asset('assets/images/conversion_rate.png'),
              title: "Conversion Rate", value: "4.6%", percent: "+2.4%"),
        ],
      ),
    );
  }

  // ================= HELPERS =================
  Widget _circleIcon(IconData icon) {
    return Container(
      height: 38.h,
      width: 38.w,
      decoration: BoxDecoration(
        color: const Color(0xff014AE5),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}

// ================= CARD =================
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String percent;
  final Widget image;
  final bool isNegative;

  const _StatCard({
    required this.title,
    required this.value,
    required this.percent,
    required this.image,
    this.isNegative = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18.r,
            backgroundColor: Colors.grey.shade100,
            child: image,
          ),
          const Spacer(),
          Text(value,
              style:
              const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          Text(title,
              style:
              const TextStyle(color: Colors.grey, fontSize: 13)),
          SizedBox(height: 6.h),
          Text(
            percent,
            style: TextStyle(
              color: isNegative ? Colors.red : Colors.green,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
