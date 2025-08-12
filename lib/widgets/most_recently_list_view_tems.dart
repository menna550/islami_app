import 'package:islami_app/utils/imports.dart';

class MostRecentlyListViewItems extends StatelessWidget {
  const MostRecentlyListViewItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
                decoration: BoxDecoration(
                    color: AppColors.mainGoldColor,
                    borderRadius: BorderRadius.circular(20)),
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.only(left: 16,),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Al-Anbiyna',
                          style: AppTextStyle.bold24.copyWith(
                              color: AppColors.mainBrownColor),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'الأنبياء',
                          style: AppTextStyle.bold24.copyWith(
                              color: AppColors.mainBrownColor),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '112 Verses  ',
                          style: AppTextStyle.bold14.copyWith(
                              color: AppColors.mainBrownColor),
                        ),
                      ],
                    ),
                    Expanded(child: Image.asset(AppImages.mostRecentlyImage))
                  ],
                ));
  }
}