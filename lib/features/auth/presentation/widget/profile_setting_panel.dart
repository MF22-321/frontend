import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileSettingsPanel extends StatefulWidget {
  const ProfileSettingsPanel({super.key});

  @override
  State<ProfileSettingsPanel> createState() => _ProfileSettingsPanelState();
}

class _ProfileSettingsPanelState extends State<ProfileSettingsPanel> {
  int selectedCartridge = 2;
  int fanLevel = 3;
  int temperature = 19;
  int selectedTheme = 1;

  final List<List<Color>> themes = [
    [Color(0xFF1E3C72), Color(0xFF2A5298)],
    [Color(0xFF232526), Color(0xFF414345)],
    [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
    [Color(0xFF11998E), Color(0xFF38EF7D)],
    [Color(0xFFFF512F), Color(0xFFDD2476)],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(40.w),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFBABABA), Color(0xFF737373)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          SizedBox(height: 20.h),
          Text(
            "Profile Settings",
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 20.h),
          Divider(color: Colors.white, thickness: 2.h),

          SizedBox(height: 20.h),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// SMART FRAGRANCE
                  Row(
                    children: [
                      Text(
                        "Smart Fragrance Control",
                        style: TextStyle(fontSize: 20.sp, color: Colors.white),
                      ),
                      const Spacer(),
                      Text(
                        "Select\nCartridge",
                        style: TextStyle(fontSize: 12.sp, color: Colors.white),
                      ),
                      SizedBox(width: 20.w),
                      _cartridgeButton("1", 1),
                      SizedBox(width: 15.w),
                      _cartridgeButton("2", 2),
                    ],
                  ),

                  SizedBox(height: 50.h),

                  /// ===============================
                  /// FAN & TEMPERATURE
                  /// ===============================
                  Text(
                    "Fan & Temperature Control",
                    style: TextStyle(fontSize: 20.sp, color: Colors.white),
                  ),

                  SizedBox(height: 30.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// FAN
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/fan.png",
                            width: 50.w,
                            color: Colors.white,
                          ),
                          SizedBox(width: 20.w),

                          Row(
                            children: List.generate(5, (index) {
                              final active = index < fanLevel;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin: EdgeInsets.symmetric(horizontal: 4.w),
                                width: 12.w,
                                height: (20 + (index * 10)).h,
                                decoration: BoxDecoration(
                                  color: active
                                      ? Colors.blue
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(5.r),
                                ),
                              );
                            }),
                          ),

                          SizedBox(width: 15.w),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  if (fanLevel < 5) {
                                    setState(() => fanLevel++);
                                  }
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 30.sp,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  if (fanLevel > 0) {
                                    setState(() => fanLevel--);
                                  }
                                },
                                icon: Icon(
                                  Icons.remove,
                                  color: Colors.white,
                                  size: 30.sp,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      /// TEMPERATURE
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/ac.png",
                            width: 50.w,
                            color: Colors.white,
                          ),
                          SizedBox(width: 10.w),

                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              color: temperature <= 20
                                  ? Colors.blue.shade200
                                  : temperature >= 26
                                  ? Colors.red.shade200
                                  : Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            child: Text(
                              "$temperature°",
                              style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              IconButton(
                                onPressed: () {
                                  if (temperature < 30) {
                                    setState(() => temperature++);
                                  }
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 30.sp,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  if (temperature > 16) {
                                    setState(() => temperature--);
                                  }
                                },
                                icon: Icon(
                                  Icons.remove,
                                  color: Colors.white,
                                  size: 30.sp,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 50.h),

                  /// ===============================
                  /// MULTIMEDIA THEME SETTINGS
                  /// ===============================
                  Text(
                    "Multimedia Theme Settings",
                    style: TextStyle(fontSize: 20.sp, color: Colors.white),
                  ),

                  SizedBox(height: 25.h),

                  CarouselSlider.builder(
                    itemCount: themes.length,
                    options: CarouselOptions(
                      height: 160.h,
                      enlargeCenterPage: true,
                      viewportFraction: 0.38,
                      enableInfiniteScroll: false,
                      onPageChanged: (index, reason) {
                        setState(() => selectedTheme = index);
                      },
                    ),
                    itemBuilder: (context, index, realIndex) {
                      bool selected = selectedTheme == index;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(vertical: 10.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25.r),
                          gradient: LinearGradient(
                            colors: themes[index],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: selected ? Colors.white : Colors.transparent,
                            width: 3,
                          ),
                          boxShadow: selected
                              ? [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.4),
                                    blurRadius: 25,
                                  ),
                                ]
                              : [],
                        ),
                        child: Stack(
                          children: [
                            if (selected)
                              Positioned(
                                top: 15.h,
                                right: 15.w,
                                child: Container(
                                  padding: EdgeInsets.all(6.r),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    size: 18.sp,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 20.h),

                  /// Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      themes.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.symmetric(horizontal: 5.w),
                        width: selectedTheme == index ? 20.w : 8.w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          color: selectedTheme == index
                              ? Colors.white
                              : Colors.white.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 30.h),

                  /// CUSTOM THEME BUTTON
                  Center(
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 40.w,
                          vertical: 14.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(25.r),
                        ),
                        child: Text(
                          "Custom Theme",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartridgeButton(String text, int value) {
    final bool selected = selectedCartridge == value;

    return GestureDetector(
      onTap: () => setState(() => selectedCartridge = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 60.w,
        height: 60.w,
        decoration: BoxDecoration(
          color: selected ? Colors.grey.shade300 : Colors.transparent,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(
            color: selected ? Colors.white : Colors.grey,
            width: 4,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
