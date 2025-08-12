import 'package:islami_app/utils/imports.dart';

class MostRecentlySection extends StatelessWidget {
  const MostRecentlySection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Most Recently',
            style: AppTextStyle.bold16.copyWith(color: AppColors.whiteColor),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.18,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 100,
                itemBuilder: (context, index) {
                  return const MostRecentlyListViewItems();
                }),
          ),
        ],
      ),
    );
  }
}
