import 'package:islami_app/utils/imports.dart';

class BuildTextFormField extends StatelessWidget {
  final TextEditingController controller;
  const BuildTextFormField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: TextFormField(
          style: AppTextStyle.bold16.copyWith(color: AppColors.whiteColor),
          controller: controller,
          decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.mainBrownColor.withOpacity(0.7),
              hintText: 'Sura Name',
              hintStyle:
                  AppTextStyle.bold16.copyWith(color: AppColors.whiteColor),
              prefixIcon: Image.asset(
                AppImages.quranLogo,
                scale: 1.5,
                color: AppColors.mainGoldColor,
              ),
              enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppColors.mainGoldColor),
                  borderRadius: BorderRadius.circular(10)),
              focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: AppColors.mainGoldColor),
                  borderRadius: BorderRadius.circular(10))),
        ));
  }
}
