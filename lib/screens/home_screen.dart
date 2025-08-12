import 'package:islami_app/utils/imports.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  static String routeName = 'home';
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AppImages.homeBackground),
                fit: BoxFit.cover)),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                AppImages.islamiLogo,
                height: MediaQuery.sizeOf(context).height * 0.22,
              ),
              BuildTextFormField(controller: _controller),
              const SizedBox(height: 20),
              const MostRecentlySection(),
              const SizedBox(height: 10),
              Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              'Suras List',
              style: AppTextStyle.bold16.copyWith(color: AppColors.whiteColor),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context,index){
                return const SurasListViewItems();
              },
              separatorBuilder: (context,index) => const Divider(indent: 64,endIndent: 64,),
              itemCount: 20),
          )
            ],
          ),
          
        ),
      ),
    );
  }
}
