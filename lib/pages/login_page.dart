import 'package:flutter/material.dart';
import 'package:mon_app/services/firebase/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(30),
          child: Form(
            key: _formKey,
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                spacing: 12,
                children: <Widget>[
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.email),
                      hintText: 'Email',
                      labelText: 'Email',
                      helperText: 'E-mail doit contenir un @ et un .',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return 'Email is required';
                      }
                      else{
                        return null;
                      }
                    }
                  ),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      hintText: 'Password',
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                      validator: (value){
                        if(value == null || value.isEmpty){
                          return 'Password is required';
                        }
                        else{
                          return null;
                        }
                      },

                  ),
                  ElevatedButton(
                      onPressed: () async {
                        if(_formKey.currentState!.validate()){
                          try{
                            await Auth().loginWithEmailAndPassword(
                                _emailController.text, _passwordController.text
                            );
                          }
                          on FirebaseAuthException catch (e){
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("${e.message}")),
                            );
                          }
                        }
                      },
                      child: Text('Login')
                  )
                ],
              ),
            )


          )
      ),
    );
  }
}
