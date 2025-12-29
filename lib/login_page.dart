// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_catalog_1/pages/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool chng = false;
  final _formkey = GlobalKey<FormState>();
  movetohome(BuildContext context) async {
    if (_formkey.currentState?.validate() ?? false) {
      setState(() {
        chng = true;
      });
      await Future.delayed(Duration(seconds: 1));
      await Navigator.pushNamed(context, Myroutes.homeroute);
      setState(() {
        chng = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Center(
        child: SingleChildScrollView(
          child: Form(
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  Image.asset(
                    "ha/ga/login.png",
                    fit: BoxFit.cover,
                    height: 300,
                  ),
                  SizedBox(height: 20.0),
                  Text(
                    "welcome my page ",
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 32.0,
                    ),
                    child: Column(
                      children: <Widget>[
                        TextFormField(
                          decoration: InputDecoration(
                            hintText: "enter usename",
                            labelText: "username",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return "username not empty";
                            }

                            return null;
                          },

                          onChanged: (value) {
                            name = value;
                            setState(() {});
                          },
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "password",
                            labelText: "enter password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return "please enter password";
                            } else if (value == null || value.length < 6) {
                              return "password should be 6 char";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20.0),
                        // ElevatedButton(
                        //   child: Text("login"),
                        //   style: TextButton.styleFrom(minimumSize: Size(150, 40)),
                        //   onPressed: () {
                        //     Navigator.pushNamed(context, Myroutes.homeroute);
                        //   },
                        // ),
                        Material(
                          color: Colors.deepPurple,
                          borderRadius: BorderRadius.circular(chng ? 20 : 8),
                          child: InkWell(
                            splashColor: const Color.fromRGBO(255, 255, 255, 1),
                            onTap: () => movetohome(context),

                            child: AnimatedContainer(
                              duration: Duration(seconds: 1),
                              width: chng ? 50 : 100,
                              height: 50,

                              alignment: Alignment.center,

                              child: chng
                                  ? Icon(Icons.done, color: Colors.amber)
                                  : Text(
                                      "login",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),

                              // shape: chng? BoxShape.circle
                              // // : BoxShape.rectangle
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
