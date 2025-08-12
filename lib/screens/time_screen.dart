import 'package:islami_app/utils/imports.dart';

class TimeScreen extends StatelessWidget {
  const TimeScreen({super.key});
  static String routeName = 'time';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("Time Screen",style: AppTextStyle.bold30,),),
    );
  }
}