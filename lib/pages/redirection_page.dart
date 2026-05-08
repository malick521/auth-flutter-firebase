import 'package:flutter/material.dart';
import 'package:mon_app/pages/home_page.dart';
import 'package:mon_app/pages/login_page.dart';
import 'package:mon_app/services/firebase/auth.dart';



class RedirectionPage extends StatefulWidget {
  const RedirectionPage({super.key});

  @override
  State<StatefulWidget> createState() => _RedirectionPageState();
}

class _RedirectionPageState extends State<RedirectionPage> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: Auth().authStateChanges,
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return const CircularProgressIndicator();
          }
          else if(snapshot.hasData){
            return const HomePage();
          }
          else{
            return const LoginPage();
          }
        }

    );
  }
}
