

import 'package:dragon1/siginn.dart';
import 'package:dragon1/splach2 home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'botn.dart';
import 'botnov.dart';
//import 'home.dart';



class Asd extends StatefulWidget {
  const Asd({super.key});

  @override
  State<Asd> createState() => _AsdState();
}

class _AsdState extends State<Asd> {
  final _krishna =GlobalKey<FormState>();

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
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.text,
        password: password.text);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Qwerty()));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("login successfully")));
  }


  final GoogleSignIn  googleSignIn = GoogleSignIn(
    clientId:
    '378499771931-htgs97b38l03e4r2vfac4hrfktl3d515.apps.googleusercontent.com',
  );

  Future<User?> signInWithGoogle(BuildContext context) async {
    FirebaseAuth _auth = FirebaseAuth.instance;
    try {
      UserCredential userCredential;
      if (kIsWeb) {
        var googleProvider = GoogleAuthProvider();
        userCredential = await _auth.signInWithPopup(googleProvider);
      } else {
        GoogleSignInAccount googleUser = (await GoogleSignIn().signIn())!;
        final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
        final googleAuthCredential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential = await _auth.signInWithCredential(googleAuthCredential);
      }
      final user = userCredential.user;
      if (user != null) {

        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
            builder: (context)=>bot()),(route)
        {
          return false;
        });

      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LOGIN",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),),),
      body: Form(
        key: _krishna,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                  controller: email,
                  onChanged: (i){
                    Sce();
                  },
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: "ENTER YOUR email",
                    border: OutlineInputBorder(),
                  ),
                  validator: (Input){
                    if(Input!.isEmpty|| Input==null|| Input.length<2)
                    {
                      return"pleaes enter valid email";
                    }
                    return null;
                  }
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                  controller: password,
                  obscureText: !showw,
                  onChanged: (i){
                    Sce();
                  },
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.key),
                    suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            showw= !showw;
                          });
                        },
                        icon: Icon(showw ? Icons.visibility : Icons.visibility_off)),
                    hintText: "ENTER YOUR PASSWORD",
                    border: OutlineInputBorder(),
                  ),
                  validator:(input){
                    if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(input!))
                    {
                      return "pleace enter the valid password";
                    }
                    return null;
                  }
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                if(_krishna.currentState!.validate())
                create();

              }, child:Text("LOGIN")),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Signuppgae()));
              }, child: Text("create account")),
            ),


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                signInWithGoogle(context);
              }, child: Text("sign with google")),
            )
          ],
        ),
      ),
    );
  }
}
