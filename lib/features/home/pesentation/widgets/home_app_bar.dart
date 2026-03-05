import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? leadingWidget;
  final Widget? titleWidget;
  final List<Widget>? actionWidgets;
  final double height;
  final Color backgroundColor;

  const HomeAppBar({
    super.key,
    this.leadingWidget,
    this.titleWidget,
    this.actionWidgets,
    this.height = 60,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      centerTitle: true,

      /// 🔹 Leading (Left)
      leading:
          leadingWidget ??
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu, color: Colors.white),
          ),

      /// 🔹 Title (Middle)
      title:
          titleWidget ??
          Image.network("https://i.imgur.com/4AiXzf8.jpeg", height: 40.h),

      /// 🔹 Actions (Right)
      actions:
          actionWidgets ??
          [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications, color: Colors.white),
            ),
          ],
    );
  }
}
