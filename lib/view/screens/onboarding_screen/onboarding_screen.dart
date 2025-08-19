import 'package:flutter/material.dart';
import 'package:slope_app/common/widgets/App_Button.dart';


class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Image.asset('assets/images/logo.png',fit: BoxFit.fill,width: 120,),

      ),
      
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            SizedBox(
              height: 250,
              child: Image.asset(
                "assets/images/onboarding_image.png",
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              "Hello !",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Best place to write life stories and\nshare your journey experiences",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.grey,fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 40),
            CustomButton(
              text: "LOGIN",
              onPressed: () => Navigator.pushNamed(context, "/login"),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, "/signup"),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10)
                ),
                side: const BorderSide(color: Color(0xff03009e),width: 3),
              ),
              child: const Text("SIGNUP",style: TextStyle(fontSize: 16),),
            ),
          ],
        ),
      ),
    );
  }
}
