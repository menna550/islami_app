import 'package:islami_app/utils/imports.dart';

class HadethScreen extends StatelessWidget {
  const HadethScreen({super.key});
  static String routeName = 'hadeth';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Hadeth Screen",style: AppTextStyle.bold30,),),
    );
  }
}