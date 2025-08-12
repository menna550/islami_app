import 'package:islami_app/utils/imports.dart';
import 'package:islami_app/widgets/build_bottom_nav_bar_icon.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});
  static String routeName = 'bottomNavScreen';

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  final List<Widget> _screens = [
    HomeScreen(),
    const HadethScreen(),
    const SebhaScreen(),
    const RadioScreen(),
    const TimeScreen()
  ];
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (value) {
            setState(() {
              _selectedIndex = value;
            });
          },
          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.mainBrownColor,
          showSelectedLabels: true,
          items: [
            BottomNavigationBarItem(
                icon: BuildBottomNavBarIcon(
                  image: AppImages.quranLogo,
                  isSelected: _selectedItem(0),
                ),
                label: 'Quran'),
            BottomNavigationBarItem(
                icon: BuildBottomNavBarIcon(
                    image: AppImages.hadethLogo, isSelected: _selectedItem(1)),
                label: 'Hadeth'),
            BottomNavigationBarItem(
                icon: BuildBottomNavBarIcon(
                    image: AppImages.sebhaLogo, isSelected: _selectedItem(2)),
                label: 'Sebha'),
            BottomNavigationBarItem(
                icon: BuildBottomNavBarIcon(
                    image: AppImages.radioLogo, isSelected: _selectedItem(3)),
                label: 'Radio'),
            BottomNavigationBarItem(
                icon: BuildBottomNavBarIcon(
                    image: AppImages.timeLogo, isSelected: _selectedItem(4)),
                label: 'Time')
          ]),
    );
  }

  bool _selectedItem(int index) {
    if (index == _selectedIndex) {
      return true;
    } else {
      return false;
    }
  }
}
