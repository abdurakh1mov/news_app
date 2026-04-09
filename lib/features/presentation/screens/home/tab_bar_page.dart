import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/presentation/screens/home/widgets/news_item.dart';
import 'package:news_app/features/presentation/state_management/main/category/category_cubit.dart';
import 'package:news_app/features/presentation/state_management/main/category/category_page_state.dart';
import 'package:news_app/features/presentation/state_management/main/category/category_state.dart';

class TabBarPage extends StatefulWidget {
  const TabBarPage({super.key, required this.category});
  final String category;

  @override
  State<TabBarPage> createState() => _TabBarPageState();
}

class _TabBarPageState extends State<TabBarPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    // ignore: strict_raw_type
    return BlocSelector<CategoryCubit, CategoryState, CategoryPageState?>(
      selector: (state) => state.categories[widget.category],
      builder: (context, categoryState) {
        if (categoryState == null || categoryState.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (categoryState.failure != null) {
          return Center(child: Text(categoryState.failure!.message));
        }

        if (categoryState.items.isEmpty) {
          return const Center(child: Text('No news'));
        }

        return ListView.builder(
          itemCount: categoryState.items.length,
          itemBuilder: (context, index) {
            return NewsItem(newsModel: categoryState.items[index]);
          },
        );
      },
    );
  }
}
