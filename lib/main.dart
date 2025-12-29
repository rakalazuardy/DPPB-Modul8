import 'package:praktikum_modul_8/ui/login_page.dart';
import 'package:praktikum_modul_8/ui/produk_form.dart';
import 'package:flutter/material.dart'; 



void main() { 
  runApp(const MyApp()); 
} 

class MyApp extends StatelessWidget { 
  const MyApp({Key? key}) : super(key: key);  

  @override 
  Widget build(BuildContext context) {  
    return const MaterialApp( 
      title: "Aplikasi Flutter Pertama",  
      home: LoginPage(), 
    ); 
  } 
} 