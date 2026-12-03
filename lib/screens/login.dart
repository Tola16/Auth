import 'package:auth/providers/auth_provider.dart';
import 'package:auth/screens/signup.dart';
import 'package:auth/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final email = TextEditingController();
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
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (gkey.currentState!.validate()) {
                  bool succes = await context.read<AuthProvider>().login(
                    email: email.text,
                    pass: pass.text,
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
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  }
                }
              },
              child: Text("Login", style: TextStyle(color: Colors.blue)),
            ),
          ],
        ),
      ),
    );
  }
}
