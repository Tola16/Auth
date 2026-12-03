import 'package:auth/providers/auth_provider.dart';
import 'package:auth/screens/login.dart';
import 'package:auth/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  final username = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final pass = TextEditingController();
  GlobalKey<FormState> gkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            SizedBox(height: 100),
            Text("SignUp", style: TextStyle(fontSize: 25, fontWeight: .w600)),
            SizedBox(height: 10),
            Form(
              key: gkey,
              child: Column(
                mainAxisSize: .min,
                children: [
                  CustomTextFormField(
                    icon: Icons.person,
                    label: "UserName",
                    obseucre: false,
                    controller: username,
                  ),

                  SizedBox(height: 9),
                  CustomTextFormField(
                    icon: Icons.email,
                    label: "Email",
                    obseucre: false,
                    controller: email,
                  ),

                  SizedBox(height: 9),
                  CustomTextFormField(
                    icon: Icons.lock,
                    label: "PassWord",
                    obseucre: true,
                    controller: pass,
                  ),
                  SizedBox(height: 9),
                  CustomTextFormField(
                    icon: Icons.phone,
                    label: "Phone",
                    obseucre: false,
                    controller: phone,
                  ),
                  SizedBox(height: 9),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (gkey.currentState!.validate()) {
                  bool succes = await context.read<AuthProvider>().signUp(
                    email: email.text,
                    pass: pass.text,
                    phone: phone.text,
                    username: username.text,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.read<AuthProvider>().auth!.msg),
                      backgroundColor: succes ? Colors.blue : Colors.red,
                    ),
                  );
                  if (succes) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  }
                }
              },
              child: Text("SignUp", style: TextStyle(color: Colors.blue)),
            ),
             SizedBox(height: 9),
            Row(
              mainAxisSize: .min,
              children: [
                Text("You Have An Account"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text("Login", style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
