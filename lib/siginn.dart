import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'botn.dart';
import 'botnov.dart';
//import 'home.dart';

class Signuppgae extends StatefulWidget {
  const Signuppgae({super.key});

  @override
  State<Signuppgae> createState() => _SignuppgaeState();
}

class _SignuppgaeState extends State<Signuppgae> {

  bool show = false;
  bool showw = false;


  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  Sce() {
    setState(() {
      email.text.isNotEmpty && password.text.isNotEmpty ? show = true : show = false;
    });
  }

  create() async
  {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.text,
        password: password.text);
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Qwerty()));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SIGNUP",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),),),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  hintText: "ENTER YOUR email",
                  border: OutlineInputBorder(),
                ),
               ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: password,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.password),
                hintText: "ENTER YOUR password",
                border: OutlineInputBorder(),
              ),
            ),
          ),
         Padding(
           padding: const EdgeInsets.all(8.0),
           child: ElevatedButton(onPressed: (){
             create();
           }, child: Text("JOIN")),
         ),
        ],
      ),
    );
  }
}
