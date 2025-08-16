import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:project/UI/signUp_View.dart';
import 'package:project/Utils/utils.dart';
import 'package:project/Widgets/round_button.dart';
import 'package:project/authentication/login_with_phone_number.dart';
import 'package:project/post/post_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool loading = false;
  //it is the unique key which is used for to identify widget
  final _formKey = GlobalKey<FormState>();
  //it also acces form satate where it use for validate or save
  //Validation mean to cheack that its true or false
  final emailController = TextEditingController();
  final PasswordController = TextEditingController();
  final _auth = FirebaseAuth.instance;

  @override
  //this function clean the meomery and dispose mean remove
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    PasswordController.dispose();
  }

  void login() {
    setState(() {
      loading = true;
    });
    _auth
        .signInWithEmailAndPassword(
          email: emailController.text,
          password: PasswordController.text,
        )
        .then((value) {
          Utils().toastMessage(value.user!.email.toString());
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => PostScreen()),
          );

          setState(() {
            loading = false;
          });
        })
        .onError((error, stackTrace) {
          debugPrint(error.toString());
          Utils().toastMessage(error.toString());
          setState(() {
            loading = false;
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.deepPurple,
          title: Center(
            child: Text(
              "Login",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //form is a special widget  where we doing form like email password
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    //every text field having validation which check it that value is true or wrong
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        hintText: "Email",
                        helperText: "enter email i.e salman@gmail.com",
                        filled: true,
                        prefixIcon: Icon(Icons.mail),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "enter email";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: PasswordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Password",
                        filled: true,
                        helperText: "enter 6 digit Password ",
                        prefixIcon: Icon(Icons.lock_open_rounded),
                      ),

                      validator: (value) {
                        if (value!.isEmpty) {
                          return "enter password";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50),

              RoundButton(
                title: "Login",
                loading: loading,

                onTap: () {
                  //here we checks all field
                  if (_formKey.currentState!.validate()) {
                    login();
                  }
                },
              ),
              SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Dont't have an acoount?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (conext) => signUpView()),
                      );
                    },
                    child: Text("Sign up"),
                  ),
                ],
              ),
              SizedBox(height: 30),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginWithPhoneNumber(),
                    ),
                  );
                },
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(child: Text("Login with phone number")),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
