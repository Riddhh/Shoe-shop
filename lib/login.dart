import 'package:flutter/material.dart';
import 'package:flutterproject/auth_controller.dart';
import 'package:flutterproject/register.dart';
import 'package:get/get.dart';


class Login extends StatelessWidget {
  Login({super.key});
  TextEditingController email = TextEditingController();

  TextEditingController password = TextEditingController();
  AuthController authController = Get.put(AuthController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Image(image: AssetImage("assets/images/logo.png"),width: 200, height: 200,),
          Text(
            "Welcome Back",
            style: TextStyle(
              color: Color(0xFF2B4162),
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text("Sign in to get started", style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: Colors.grey.shade500
          ),),
          SizedBox(height: 69),

          Padding(
            padding: const EdgeInsets.only(left: 30, right: 30, top: 20),
            child: TextField(
              controller: email,
              decoration: InputDecoration(
                floatingLabelStyle: TextStyle(color: Colors.blue[700]),
                label: Text("Email"),

                labelStyle: TextStyle(
                  color: Color(0xFF339CC8),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    width: 1.3,

                    color: Colors.blue.shade800,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30, right: 30, top: 20),
            child: TextField(
              controller: password,
              decoration: InputDecoration(
                floatingLabelStyle: TextStyle(color: Colors.blue[700]),
                label: Text("Password"),

                labelStyle: TextStyle(
                  color: Color(0xFF339CC8),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    width: 1.3,

                    color: Colors.blue.shade800,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(color: Color(0xFF3066BE)),
                ),
              ),
            ),
          ),
          SizedBox(height: 25),
          InkWell(
            onTap: () {
              authController.signIn(email.text, password.text);
              // Get.offAll(()=> Home());
              

            },
            child: Container(
              width: 350,
              height: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Color(0xFF1A73A4),
              ),
              child: Center(
                child: Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,

            children: [
              Text("Don't have an account?",style: TextStyle(
                fontSize: 16
              ),),
              SizedBox(width: 4),
              TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size(0, 0)
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Register()));
                }, 
                child: Text("Sign up",style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF339CC8),
                  fontWeight: FontWeight.bold,
                ),)
                ),
            ],
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              Container(
                width: 135,
                height: 1,
                color: Colors.grey,
              ),
              Text("OR"),
              Container(
                width: 135,
                height: 1,
                color: Colors.grey,
              ),
            ],
          ),
          SizedBox(height: 20,),
          InkWell(
            onTap: () {
              authController.signInWithGoogle();
            },
            child: Container(
              width: 350,
              height: 55,
              decoration: BoxDecoration(
                
                border: BoxBorder.all(color: Colors.grey,width: 1.2),
                borderRadius: BorderRadius.circular(20),
                
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image(image: AssetImage("assets/images/google.png")),
                    Text("Sign in with Google", style: TextStyle(fontSize: 18,
                      fontWeight: FontWeight.w500
                    ),
                    
                    ),
                  ],
                ),
              ),
            ),
          ),
           SizedBox(height: 15,),
          // InkWell(
          //   child: Container(
          //     width: 350,
          //     height: 55,
          //     decoration: BoxDecoration(
                
          //       border: BoxBorder.all(color: Colors.grey,width: 1.2),
          //       borderRadius: BorderRadius.circular(20),
                
          //     ),
          //     child: Padding(
          //       padding: const EdgeInsets.all(5.0),
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [
          //           Image(image: AssetImage("assets/images/facebook.webp")),
          //           Text("Sign in with Facebook", style: TextStyle(fontSize: 18,
          //             fontWeight: FontWeight.w500
          //           ),
                    
          //           ),
          //         ],
          //       ),
          //     ),
          //   ),
          // )


         
        ],
      ),
    );
  }
}