import 'package:flutter/material.dart';
import 'package:slope_app/common/widgets/App_Button.dart';
import 'package:slope_app/services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> _signup() async {
    if (_formKey.currentState!.validate()) {
      await AuthService.signup(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Signup successful! Please login.")),
        );
        Navigator.pushReplacementNamed(context, "/login");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () => Navigator.pop(context))),
      body: SingleChildScrollView( // 👈 important
        physics: const BouncingScrollPhysics(), // optional: smooth bounce effect
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Hi !", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text("Create a new account", style: TextStyle(color: Colors.grey,fontSize: 22)),
                const SizedBox(height: 32),

                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person),
                    hintText: "Full Name",
                  ),
                  validator: (value) => value!.isEmpty ? "Enter full name" : null,
                ),
                SizedBox(height: size.height * 0.05),

                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.alternate_email),
                    hintText: "Email",
                  ),
                  validator: (value) =>
                  value!.contains("@") ? null : "Enter valid email",
                ),
                SizedBox(height: size.height * 0.05),

                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.key),
                    hintText: "Password",
                  ),
                  validator: (value) =>
                  value!.length < 6 ? "Min 6 characters required" : null,
                ),

                SizedBox(height: size.height * 0.07),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: CustomButton(text: "SIGN UP", onPressed: _signup),
                ),

                const SizedBox(height: 30),

                Row(
                  children: const [
                    Expanded(child: Divider()),
                    SizedBox(width: 20),
                    Text("or", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(width: 20),
                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 30),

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
                    const Text("Already have an account? "),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, "/login"),
                      child: const Text(
                        "Login",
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
}

Widget socialMediaButtons() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset("assets/logos/google.png", height: 40, width: 40),
      const SizedBox(width: 20),
      Image.asset("assets/logos/fb.png", height: 40, width: 40),
      const SizedBox(width: 20),
      Image.asset("assets/logos/apple.png", height: 40, width: 40),
    ],
  );
}
