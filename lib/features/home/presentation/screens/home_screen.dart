import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:hr_wazen/features/reports/presentation/screens/reports_scene.dart';
import 'package:hr_wazen/features/requests/presentation/screens/requests_screen.dart';
import 'package:hr_wazen/features/security/presentation/screens/security_screen.dart';
import 'package:hr_wazen/features/tasks/presentation/screens/tasks_screen.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: AppColors.primary,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
    ),
      child: BlocProvider<BottomNavCubit>(
        create: (context) => getIt.get<BottomNavCubit>()..setIsRegister(),
        child: Builder(
          builder: (ctx) {
            final bottomNavCubit = ctx.read<BottomNavCubit>();
            return PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, result) {
                if (didPop) return;
                if (bottomNavCubit.currentPage != 0) {
                  bottomNavCubit.changePage(page: 0);
                  return;
                }
                SystemNavigator.pop();
              },
              child: Scaffold(
                bottomNavigationBar: const HomeBottomNav(),
                body: PageView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: bottomNavCubit.pageController,
                  onPageChanged: (value) {
                    bottomNavCubit.onPageChanged(page: value);
                  },
                  children: const [
                     DashboardScreen(),
                     TasksScreen(),
                     ReportsScreen(),
                     RequestsScreen(),
                     SecurityScreen(),

                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

//TODO: Remove when implementing actual pages, This is just a sample
// Template Page for demonstration
class PageTemplate extends StatelessWidget {
  const PageTemplate({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
