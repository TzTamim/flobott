import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../gen/colors.gen.dart';
import '../constants/text_font_style.dart';
import 'features/home/pesentation/home_screen.dart';




class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
  HomeScreen(),
  Center(child: Text("Listings", style: TextStyle(color: Colors.white))),
  Center(child: Text("Reports", style: TextStyle(color: Colors.white))),  
  Center(child: Text("Profile", style: TextStyle(color: Colors.white))),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: _screens[_selectedIndex],

      bottomNavigationBar: Container(
        height: 110.h,
        padding: EdgeInsets.only(bottom: 20.h),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [

            Container(
              height: 70.h,
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1D1F),
                borderRadius: BorderRadius.circular(25.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.cFFFFFF.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navItem(Icons.home_outlined, Icons.home_filled, "Home", 0),
                  _navItem(Icons.list_alt_outlined, Icons.list_alt_rounded, "Listings", 1),

                  SizedBox(width: 50.w),

                  _navItem(Icons.chat_bubble_outline, Icons.chat_bubble_rounded, "Reports", 2),
                  _navItem(Icons.person_outline, Icons.person_rounded, "Profile", 3),
                ],
              ),
            ),

            Positioned(
              top: 0,
              child: Container(
                height: 60.r,
                width: 60.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF0D1217),
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.all(4.r),
                  child: FloatingActionButton(
                    onPressed: () {
                      // optional center action
                    },
                    backgroundColor: AppColors.c1466D9,
                    elevation: 0,
                    shape: const CircleBorder(),
                    child: Icon(Icons.add, color: Colors.white, size: 30.sp),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem(
      IconData activeIcon,
      IconData inactiveIcon,
      String label,
      int index,
      ) {
    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSelected ? activeIcon : inactiveIcon,
            color: isSelected
                ? AppColors.c1466D9
                : const Color(0xFF6F767E),
            size: 24.sp,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextFontStyle.textStyle12c798090Inter400.copyWith(
              color: isSelected
                  ? AppColors.c1466D9
                  : const Color(0xFF6F767E),
              fontSize: 10.sp,
              fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}