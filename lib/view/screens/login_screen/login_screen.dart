import 'package:flutter/material.dart';
import 'package:slope_app/common/widgets/App_Button.dart';
import 'package:slope_app/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      bool success = await AuthService.login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      if (success) {
        if (mounted) {
          Navigator.pushReplacementNamed(context, "/home");
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Invalid email or password")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;
    return Scaffold(
      appBar: AppBar(
          leading: BackButton(onPressed: () => Navigator.pop(context))),
      body: SingleChildScrollView( // 👈 Wrap with scroll
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Welcome !", style: TextStyle(
                    fontSize: 36, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text("Sign in to continue",
                    style: TextStyle(color: Colors.grey, fontSize: 22)),
                SizedBox(height: size.height * 0.1),

                Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.alternate_email),
                        hintText: "Email",
                      ),
                      validator: (value) =>
                      value!.contains("@") ? null : "Enter valid email",
                    ),
                    SizedBox(height: size.height * 0.07),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.key),
                        hintText: "Password",
                      ),
                      validator: (value) =>
                      value!.isEmpty ? "Enter password" : null,
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.07),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: CustomButton(text: "LOGIN", onPressed: _login),
                ),

                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                        "Forgot Password?", style: TextStyle(fontSize: 16)),
                  ),
                ),

                Row(
                  children: [
                    const Expanded(child: Divider()),
                    const SizedBox(width: 20),
                    const Text("or", style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 20),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    "Social Media Login",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                socialMediaButtons(),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don’t have an account? "),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, "/signup"),
                      child: const Text(
                        "Sign up",
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget socialMediaButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Image.asset(
          "assets/logos/google.png",
          height: 40,
          width: 40,
        ),
        const SizedBox(width: 20),
        Image.asset(
          "assets/logos/fb.png",
          height: 40,
          width: 40,
        ),
        const SizedBox(width: 20),
        Image.asset(
          "assets/logos/apple.png",
          height: 40,
          width: 40,
        ),
      ],
    );
  }
}

