import 'package:islami_app/utils/imports.dart';

class PageViewContent extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  const PageViewContent({super.key, required this.image, required this.title,  this.subtitle = ''});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          image,
          height: MediaQuery.sizeOf(context).height * 0.42,
        ),
        const SizedBox(height: 10,),
        Text(
          title,
          style: AppTextStyle.bold24,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10,),
        Text(
          subtitle,
          style: AppTextStyle.bold20,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
