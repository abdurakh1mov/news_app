import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/injector/injector.dart';
import 'package:news_app/features/presentation/screens/home/tab_bar_page.dart';
import 'package:news_app/features/presentation/screens/home/widgets/home_app_bar.dart';
import 'package:news_app/features/presentation/state_management/main/category/category_cubit.dart';
import 'package:screen/screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static Widget provider() {
    return BlocProvider(
      create: (context) => getIt<CategoryCubit>(),
      child: const HomeScreen(),
    );
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  final categories = const [
    'Business',
    'General',
    'Entertainment',
    'Health',
    'Technology',
    'Science',
    'Sports',
  ];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: categories.length, vsync: this);

    // Lazy loading – birinchi tab
    context.read<CategoryCubit>().fetchFirst(categories[0]);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      final category = categories[_tabController.index];
      context.read<CategoryCubit>().fetchFirst(category);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Screen(
      body: Column(
        children: [
          const HomeAppBar(),
          TabBar(
            controller: _tabController,
            isScrollable: true,
            tabs: categories.map((e) => Tab(text: e)).toList(),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: categories.map((category) {
                return TabBarPage(category: category);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
