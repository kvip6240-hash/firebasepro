import 'dart:async';

import 'package:dragon1/profile.dart';
import 'package:dragon1/theme.dart';
import 'package:flutter/material.dart';

import 'botn.dart';
import 'botnov.dart';
//import 'home.dart';
import 'image pic 1.dart';
import 'list one.dart';
import 'login.dart';


class arms extends StatefulWidget {
  const arms({super.key});

  @override
  State<arms> createState() => _armsState();
}

class _armsState extends State<arms> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Asd()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/tech.jpeg', width:500, height:600,fit: BoxFit.fill,),
          SizedBox(height: 20),

        ],
      ),
      )
    );
  }
}