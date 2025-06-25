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
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("ha/ga/login.png", fit: BoxFit.cover, height: 300),
              SizedBox(height: 20.0),
              Text(
                "welcome my page $name",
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
                      ),
                      onChanged: (value) {
                        name = value;
                        setState(() {});
                      },
                    ),
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "password",
                        labelText: "enter password",
                      ),
                    ),
                    SizedBox(height: 20.0),
                    // ElevatedButton(
                    //   child: Text("login"),
                    //   style: TextButton.styleFrom(minimumSize: Size(150, 40)),
                    //   onPressed: () {
                    //     Navigator.pushNamed(context, Myroutes.homeroute);
                    //   },
                    // ),
                    InkWell(
                      splashColor: Colors.amber,
                      onTap: () async {
                        setState(() {
                          chng = true;
                        });

                        await Future.delayed(Duration(seconds: 1));
                        Navigator.popAndPushNamed(context, Myroutes.homeroute);
                      },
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
                        decoration: BoxDecoration(
                          color: Colors.deepPurple,

                          // shape: chng? BoxShape.circle
                          // // : BoxShape.rectangle
                          borderRadius: BorderRadius.circular(chng ? 20 : 8),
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
    );
  }
}
