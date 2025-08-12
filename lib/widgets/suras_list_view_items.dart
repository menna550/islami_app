import 'package:islami_app/utils/imports.dart';

class SurasListViewItems extends StatelessWidget {
  const SurasListViewItems({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(AppImages.ayaNumber),
      title: Text('Al-Fatiha',
          style: AppTextStyle.bold20.copyWith(color: AppColors.whiteColor)),
      subtitle: Text('7 Verses',
          style: AppTextStyle.bold14.copyWith(color: AppColors.whiteColor)),
      trailing: Text('الفاتحه',
          style: AppTextStyle.bold20.copyWith(color: AppColors.whiteColor)),
    );
  }
}
