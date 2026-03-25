import 'package:flutter/material.dart';
import '../../customization/custom_textfield.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool showPassword = false;

  final RegExp emailValidatorRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  final RegExp passwordValidatorRegExp = RegExp(
    r"^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*\W).{6,16}$",
  );

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    final firestore = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 20),

            CustomTextField(
              controller: nameController,
              labelText: "Name",
              hintText: "Enter your name",
              validator: (value) =>
              value!.isEmpty ? "Enter name" : null,
              keyboardType: TextInputType.name,
              maxLine: 1,
            ),

            SizedBox(height: 15),

            CustomTextField(
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
              labelText: "Email",
              hintText: "Enter email",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                if (!emailValidatorRegExp.hasMatch(value)) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),

            SizedBox(height: 15),

            CustomTextField(
              controller: passwordController,
              labelText: "Password",
              hintText: "Enter password",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your password';
                }
                if (!passwordValidatorRegExp.hasMatch(value)) {
                  return 'Password must be atleast 6 characters, include uppercase, lowercase, number, and special character.';
                }
                return null;
              },

              keyboardType: TextInputType.text,
              obsureText: !showPassword,
              sufFixIcon: IconButton(
                icon: Icon(
                  showPassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: Colors.black,
                ),
                onPressed: () {
                  setState(() {
                    showPassword = !showPassword;
                  });
                },
              ),
              maxLine: 1,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    var user = await auth.register(
                      emailController.text.trim(),
                      passwordController.text.trim(),
                    );

                    if (user != null) {
                      await firestore.saveUser(
                        user.uid,
                        nameController.text.trim(),
                        emailController.text.trim(),
                      );

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    }
                  }
                },
              child: Text("Register"),
            ),
          ],
        ),
      ),
    );
  }
}