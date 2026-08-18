import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/features/home/presentation/screens/tabs/home_tab.dart';
import 'package:flutter/material.dart';
import '../../../../generated/locale_keys.g.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../widgets/custom_drawer.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    HomeTab(),
    const Center(child: Text('Contract Screen')),
    const Center(child: Text('My Orders Screen')),
    const Center(child: Text('Offers Screen')),
    const Center(child: Text('Contact Us Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.home_welcomeCustomer.tr(),
          style: context.textTheme.titleLarge,
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
        ],
      ),
      drawer: const CustomSideDrawer(),
      body: _screens[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
