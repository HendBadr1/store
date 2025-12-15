import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled2/featuers/auth/view/screens/register_screen.dart';


import '../../../../core/helper/cash_helper.dart';
import '../../../home/views/screens/home_screen.dart';
import '../../cubit/auth_cubit.dart';
import '../../cubit/auth_state.dart'; // 🩵 مكتبة الأنيميشن

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) async {
            if (state is LoginSucess) {
              if (state.model.statues == "success") {
                await Cash.SaveData(key: "token", value: state.model.token ?? "");
                await Cash.SaveData(key: "nationalId", value: state.model.nationalId ?? "");
                Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (context) => const HomeScreen()));
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(state.model.message),
                  backgroundColor: Colors.blue,
                ));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(state.model.message),
                  backgroundColor: Colors.red,
                ));
              }
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      // 🔵 اللوجو
                      Center(
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.blue.shade100,
                          child: Icon(Icons.medical_services_rounded,
                              color: Colors.blue, size: 45),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 🔹 أنيميشن "Welcome Back 👋"
                      FadeInLeft(
                        duration: const Duration(milliseconds: 900),
                        child: const Text(
                          "Welcome Back 👋",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Login to your account to continue",
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                      const SizedBox(height: 40),

                      // 🧾 الفورم
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            _buildTextField(emailController, "Email", Icons.email),
                            _buildTextField(passwordController, "Password", Icons.lock,
                                isObscure: true),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                minimumSize: const Size(double.infinity, 55),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16)),
                              ),
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  BlocProvider.of<AuthCubit>(context).logincubit(
                                    email: emailController.text,
                                    password: passwordController.text,
                                  );
                                }
                              },
                              child: state is LoadingAuth
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : const Text("Login",
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.white)),
                            ),
                            const SizedBox(height: 15),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const RegisterScreen()));
                              },
                              child: const Text(
                                "Don’t have an account? Register here",
                                style: TextStyle(color: Colors.blue),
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
          },
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String labelText, IconData icon,
      {bool isObscure = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: isObscure,
        validator: (value) => value!.isEmpty ? 'This field is required' : null,
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: Icon(icon, color: Colors.blue),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
