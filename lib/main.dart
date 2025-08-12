import 'package:islami_app/utils/imports.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  bool seenOnboarding = prefs.getBool('seenOnbarding')?? false;
  runApp(MyApp(seenOnboarding: seenOnboarding,));
}

class MyApp extends StatelessWidget {
  final bool seenOnboarding;
  const MyApp({super.key,required this.seenOnboarding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.mainBrownColor ,
        canvasColor: AppColors.mainGoldColor,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainGoldColor),
      ),initialRoute:seenOnboarding? BottomNavScreen.routeName : OnboardingScreen.routeName,
      routes: {
        OnboardingScreen.routeName : (context)=> const OnboardingScreen(),
        HomeScreen.routeName : (context)=>  HomeScreen(),
        HadethScreen.routeName : (context)=> const HadethScreen(),
        RadioScreen.routeName : (context)=> const RadioScreen(),
        SebhaScreen.routeName : (context)=> const SebhaScreen(),
        TimeScreen.routeName : (context)=> const TimeScreen(),
        BottomNavScreen.routeName : (context)=> const BottomNavScreen(),
      },
    );
  }
}

