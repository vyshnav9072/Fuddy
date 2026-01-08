import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fuddy/Screens/food_list_screen.dart';
import 'package:fuddy/Screens/login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 50, top: 1),
            child: Image.asset("assets/images/app_logo.png"),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50, top: 1),
            child: Text("CREATE NEW ACCOUNT"),
          ),
          SizedBox(height: 5),
          Center(
            child: SizedBox(
              width: 350,
              child: TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Enter your name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 5),
          SizedBox(
            width: 350,
            child: TextFormField(
              decoration: const InputDecoration(
                labelText: 'Email address',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          ),
          SizedBox(height: 5),
          SizedBox(
            width: 350,
            child: TextFormField(
              decoration: const InputDecoration(
                labelText: ' Mobile number ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: 300,
            child: ElevatedButton(
              onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, //
              ),
              child: Text("Get Start"),
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 150),
            child: Row(
              children: [
                Text("already have an account ?"),
                TextButton(onPressed: (){
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
                },child: Text("sign in ",style:TextStyle(color: Colors.orange),))
              ],
            ),
          )
        ],
        
      ),
    );
  }
}
