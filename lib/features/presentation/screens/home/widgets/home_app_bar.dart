import 'package:news_app/core/utils/all_imports.dart';
import 'package:news_app/features/presentation/widgets/w_scale.dart';
import 'package:news_app/shared/themes/app_colors.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.o, vertical: 4.o),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              WScaleAnimation(onTap: () {}, child: Assets.icons.menu.svg()),
              Text("Breaking News", style: context.appTypography.w700f24),
              WScaleAnimation(
                onTap: () {},
                child: Assets.icons.notification.svg(),
              ),
            ],
          ),
        ),
        Divider(thickness: 1, color: context.appColors.grey, height: 1),
      ],
    );
  }
}
