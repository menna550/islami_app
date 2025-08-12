import 'package:islami_app/utils/imports.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});
  static String routeName = 'sebha';

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  int _counter = 0;

  void _onSebhaTab(){
    setState(() {
      _counter++;
      angle += 20;
      if(_counter == 33){
        _counter = 0;
        index +=1;
      }
      if(index == 4){
        index=0;
      }
    });
  }
  double angle = 0;
  final List<String> _athkar =['سُـبْحانَ اللهِ','الحَمْـدُ لله','لا إلهَ إلاّ اللّهُ','اللهُ أكْـبَر'];
  int index = 0;
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AppImages.sebhaBackground),
                fit: BoxFit.cover)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AppImages.islamiLogo,height: size.height *0.22,),
              Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                  style: AppTextStyle.bold30, textAlign: TextAlign.center),
              const SizedBox(height: 20),
              Expanded(
                child: Stack(
                  children: [
                    Positioned(
                      left: size.width*0.48,
                      child: Image.asset(AppImages.sebhaHead, height: size.height * 0.098,)),
                    Positioned(
                      top: size.height * 0.089,
                      child: Transform.rotate(
                        angle: angle,
                        child: Image.asset(AppImages.sebhaBody,height: MediaQuery.sizeOf(context).height * 0.42,width: MediaQuery.sizeOf(context).width,)
                        
                      ),
                    ),
                    Positioned(
                      top: size.height * 0.25,
                      left: size.width * 0.3,
                      child: InkWell(
                      onTap: () {
                        _onSebhaTab();
                      },
                        child:SizedBox(
                          height: 60,
                          width: size.width * 0.4,
                          child: Text(
                              _athkar[index],
                              style: AppTextStyle.bold30,
                              textAlign: TextAlign.center,
                            ),
                        ),
                      ),
                                    ),
                    Positioned(
                      top: size.height * 0.32,
                      left: size.width * 0.47,
                      child: Text(
                          '$_counter',
                          style: AppTextStyle.bold30,
                        ),
                ),
                ],
                ),
              ),
            ],
          ),
        ),
      
    );
  }
}
/*
Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                        Text(
                          'سبحان الله',
                          style: AppTextStyle.bold30,
                        ),
                        const SizedBox(height: 16),
                        Text('$_counter', style: AppTextStyle.bold30),
                      ],
                    ), */