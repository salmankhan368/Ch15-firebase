import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project/Utils/utils.dart';
import 'package:project/Widgets/round_button.dart';
import 'package:project/authentication/login_screen.dart';

class signUpView extends StatefulWidget {
  const signUpView({super.key});

  @override
  State<signUpView> createState() => _signUpViewState();
}

class _signUpViewState extends State<signUpView> {
  //it is the unique key which is used for to identify widget
  final _formKey = GlobalKey<FormState>();
  //it also acces form satate where it use for validate or save
  //Validation mean to cheack that its true or false
  final emailController = TextEditingController();
  final PasswordController = TextEditingController();
  bool loading = false;
  FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  //this function clean the meomery and dispose mean remove
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    PasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.deepPurple,
        title: Center(
          child: Text(
            "SignUp",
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
              title: "SignUp",
              loading: loading,
              onTap: () {
                setState(() {
                  loading = true;
                });
                //here we checks all field
                if (_formKey.currentState!.validate()) {
                  _auth
                      .createUserWithEmailAndPassword(
                        email: emailController.text.toString(),
                        password: PasswordController.text.toString(),
                      )
                      .then((value) {
                        setState(() {
                  loading = false;
                });
                      })
                      .onError((error, stackTrace) {
                        
                        Utils().toastMessage(error.toString());
                      });
                      setState(() {
                  loading = false;
                });
                }
              },
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("already have an acoount?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (conext) => LoginScreen()),
                    );
                  },
                  child: Text("login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
