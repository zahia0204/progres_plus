import 'package:flutter/material.dart';
import 'package:progres_plus/themes/app_colors.dart';
import 'package:progres_plus/themes/app_typography.dart';
import 'package:progres_plus/pages/HomeScreen.dart'; 


class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController _registrationController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlue,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
  
              const SizedBox(height: 60),
                  
Center(
  child: Column(
    children: [
      
      Image.asset(
        'assets/images/logo.png',
        width: 180,
        height: 180,
        errorBuilder: (context, error, stackTrace) {
          print('===== ERROR DETAILS =====');
          print('Error: $error');
          print('Stack: $stackTrace');
          return Container(
            width: 200,
            height: 200,
            color: Colors.red,
            child: Center(
              child: Text(
                'Image Not Found',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
      
    ],
  ),
),
             
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navyBlue,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _registrationController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'enter your registration number',
                    hintStyle: context.bodySmall?.copyWith(
                      color: AppColors.anotherGrey,
                    ),
                    prefixIcon: Icon(
                      Icons.person_outline,
                      color: AppColors.neutralBlue,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              
             
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navyBlue,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'enter your password',
                    hintStyle: context.bodySmall,
                    prefixIcon: Icon(
                      Icons.lock_outline,
                      color: AppColors.neutralBlue,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(

onPressed: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const HomeScreen(), 
    ),
  );
},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.navyBlue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'LOG IN',
                    style: context.labelLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

                const SizedBox(height: 8),
                Center(  
                  child: Text(
                    'Ministry of High Education & Scientific Research',
                    style: context.bodySmall?.copyWith(
                      color: AppColors.anotherGrey,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center, 
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}