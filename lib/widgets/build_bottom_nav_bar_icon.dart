import 'package:islami_app/utils/imports.dart';

class BuildBottomNavBarIcon extends StatelessWidget {
  final String image;
  final bool  isSelected;
  const BuildBottomNavBarIcon({
    super.key,
    required this.image, required this.isSelected
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(66),
            color: isSelected ? AppColors.mainBrownColor.withOpacity(0.6) : Colors.transparent),
        child: ImageIcon(AssetImage(image)));
  }
}