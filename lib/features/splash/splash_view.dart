import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../core/helpers/cache_helper.dart';
import '../auth/login/login_view.dart';
import '../home_nav/view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),()async{
      CacheHelper.getToken().then((value){
        if(value != null && value.isNotEmpty){
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>HomeNav()));
        }else{
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>LoginScreen()));
        }
      }
      );
    }
    );
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.asset(
            'assets/json/lottie_splash.json',
          fit: BoxFit.cover
        )
      ),
    );
  }
}
