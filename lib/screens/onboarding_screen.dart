import 'package:islami_app/utils/imports.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  static String routeName = 'onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Image.asset(
              AppImages.islamiLogo,
              height: MediaQuery.sizeOf(context).height * 0.22,
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.6,
              child: PageView(
                controller: _controller,
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                children: const [
                  PageViewContent(
                      image: AppImages.welcomeImage,
                      title: 'Welcome To Islmi App'),
                  PageViewContent(
                      image: AppImages.mosque,
                      title: 'Welcome To Islmi App',
                      subtitle:
                          'We Are Very Excited To Have You In Our Community'),
                  PageViewContent(
                    image: AppImages.quranImage,
                    title: 'Reading the Quran',
                    subtitle: 'Read, and your Lord is the Most Generous',
                  ),
                  PageViewContent(
                    image: AppImages.handesImage,
                    title: 'Bearish',
                    subtitle: 'Praise the name of your Lord, the Most High',
                  ),
                  PageViewContent(
                    image: AppImages.micImage,
                    title: 'Holy Quran Radio',
                    subtitle:
                        'You can listen to the Holy Quran Radio through the application for free and easily',
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                      InkWell(
                          onTap: () {
                            _controller.previousPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOut);
                          },
                          child: Text(
                            currentPage != 0 ?
                            'Back' : '          ',
                            style: AppTextStyle.bold16,
                          )),
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 5,
                    effect: const ExpandingDotsEffect(
                        activeDotColor: AppColors.mainGoldColor,
                        dotColor: AppColors.greyColor,
                        dotHeight: 7,
                        dotWidth: 7),
                  ),
                  currentPage == 4
                      ? InkWell(
                          onTap: () async{
                            await finishOnboarding(context);
                            Navigator.pushReplacementNamed(
                                context, BottomNavScreen.routeName);
                          },
                          child: Text(
                            'Finish',
                            style: AppTextStyle.bold16,
                          ))
                      : InkWell(
                          onTap: () {
                            _controller.nextPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOut);
                          },
                          child: Text(
                            'Next',
                            style: AppTextStyle.bold16,
                          ))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
  Future<void> finishOnboarding(BuildContext context)async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('seenOnbarding', true);
  }
}
