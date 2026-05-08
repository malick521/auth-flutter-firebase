import 'package:flutter/material.dart';
import 'package:mon_app/services/firebase/auth.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final user = Auth().currentUser;
  bool _isLoading = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page Acceuil'),
        elevation: 12,
      ),
      body: Container(

            width: 500,
            padding: EdgeInsets.all(30),

            decoration: BoxDecoration(
                color: Colors.white
            ),

            child: Column(
              children: [
                Text("Bienvenue sur votre profile !",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
                Text(user?.email ?? 'User mail'),
                ElevatedButton(
                    onPressed: (){
                      Auth().logout();
                      setState(() {
                        _isLoading  = true;
                      });
                    },
                    child: _isLoading ? const CircularProgressIndicator() : Text('Deconnexion'),
                )]),
        ),
    );
  }
}
