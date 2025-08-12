import 'package:islami_app/utils/imports.dart';

class RadioScreen extends StatelessWidget {
  const RadioScreen({super.key});
  static String routeName = 'radio';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Radio Screen",style: AppTextStyle.bold30,),),
    );
  }
}