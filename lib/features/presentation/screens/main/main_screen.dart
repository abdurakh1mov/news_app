import 'package:flexible_size/flexible_size.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/generated/assets.gen.dart';
import 'package:news_app/shared/themes/app_colors.dart';
import 'package:news_app/shared/themes/app_typography.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.appTypography;
    final appColors = context.appColors;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          backgroundColor: appColors.background,
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
          selectedLabelStyle: textStyle.w600f14,
          unselectedLabelStyle: textStyle.w600f14,
          selectedItemColor: appColors.primary,
          unselectedItemColor: appColors.grey,
          currentIndex: navigationShell.currentIndex,
          onTap: _onTap,
          items: [
            BottomNavigationBarItem(
              icon: _svg(svg: Assets.icons.home, color: appColors.grey),
              activeIcon: _svg(
                svg: Assets.icons.home,
                color: appColors.primary,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: _svg(svg: Assets.icons.search, color: appColors.grey),
              activeIcon: _svg(
                svg: Assets.icons.search,
                color: appColors.primary,
              ),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: _svg(svg: Assets.icons.profile, color: appColors.grey),
              activeIcon: _svg(
                svg: Assets.icons.profile,
                color: appColors.primary,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _svg({required SvgGenImage svg, required Color color}) {
    return svg.svg(
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      height: 28.o,
      width: 28.o,
    );
  }
}
