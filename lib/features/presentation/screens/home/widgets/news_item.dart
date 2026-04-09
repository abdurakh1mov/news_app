import 'package:news_app/core/utils/all_imports.dart';
import 'package:news_app/features/data/models/news/news_response_model.dart';
import 'package:news_app/features/presentation/widgets/cached_net_image.dart';

class NewsItem extends StatelessWidget {
  const NewsItem({super.key, required this.newsModel});
  final NewsModel newsModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        24.h.gapY,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: AppCachedNetImage(
                borderRadius: BorderRadius.circular(12.o),
                imageUrl: newsModel.urlToImage,
                height: 140.h,
                width: double.infinity,
              ),
            ),
            8.w.gapX,
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  Text(
                    newsModel.title ?? '',
                    textAlign: TextAlign.start,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.appTypography.w700f16,
                  ),
                  12.h.gapY,
                  Text(
                    newsModel.description ?? '',
                    textAlign: TextAlign.start,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: context.appTypography.w600f14,
                  ),
                ],
              ),
            ),

            12.h.gapY,
          ],
        ),
      ],
    ).paddingOnly(left: 12.w, right: 12.w);
  }
}
