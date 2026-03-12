import 'package:flutter/material.dart';
import 'home.dart';

class Login extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<Login> {

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;
  String error = "";

  void login() {

    String username = usernameController.text;
    String password = passwordController.text;

    if(username.isEmpty || password.isEmpty){
      setState(() {
        error = "Username dan Password tidak boleh kosong";
      });
    }
    else if(username != "aini"){  
      setState(() {
        error = "Username salah";
      });
    }
    else if(password != "045"){
      setState(() {
        error = "Password salah";
      });
    }
    else{
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MenuModel(username: username),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Page")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                labelText: "Username"
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: passwordController,
              obscureText: hidePassword,
              decoration: InputDecoration(
                labelText: "Password",
                suffixIcon: IconButton(
                  icon: Icon(hidePassword ? Icons.visibility : Icons.visibility_off),
                  onPressed: (){
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                )
              ),
            ),

            SizedBox(height: 10),

            Text(
              error,
              style: TextStyle(color: Colors.red),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: login,
              child: Text("Login"),
            )

          ],
        ),
      ),
    );
  }
}