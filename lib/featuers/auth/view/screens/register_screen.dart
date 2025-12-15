import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/helper/cash_helper.dart';
import '../../cubit/auth_cubit.dart';
import '../../cubit/auth_state.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final ImagePicker picker = ImagePicker();
  Uint8List? webImageBytes;
  String? profileImagePath;
  String? profileImageBase64;

  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.blue),
              title: const Text("Take Photo"),
              onTap: () async {
                final pickedFile =
                await picker.pickImage(source: ImageSource.camera);
                if (pickedFile != null) {
                  final bytes = await pickedFile.readAsBytes();
                  setState(() {
                    profileImagePath = pickedFile.path;
                    profileImageBase64 = base64Encode(bytes);
                  });
                }
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo, color: Colors.blue),
              title: const Text("Choose from Gallery"),
              onTap: () async {
                final pickedFile =
                await picker.pickImage(source: ImageSource.gallery);
                if (pickedFile != null) {
                  final bytes = await pickedFile.readAsBytes();
                  setState(() {
                    profileImagePath = pickedFile.path;
                    profileImageBase64 = base64Encode(bytes);
                  });
                }
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) async {
            if (state is AuthSuccess) {
              if (state.model.statues == "success") {
                await Cash.SaveData(key: "token", value: state.model.token ?? "");
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.model.message),
                    backgroundColor: Colors.blue,
                  ),
                );
                Future.delayed(const Duration(milliseconds: 700), () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (c) => const LoginScreen()),
                  );
                });
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.model.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    FadeInLeft(
                      child: const Text(
                        "Welcome 👋",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Create your account below",
                      style: TextStyle(color: Colors.black54, fontSize: 16),
                    ),
                    const SizedBox(height: 30),
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.blue.shade100,
                        backgroundImage: profileImagePath != null
                            ? FileImage(File(profileImagePath!))
                            : null,
                        child: profileImagePath == null
                            ? const Icon(Icons.camera_alt,
                            size: 40, color: Colors.blue)
                            : null,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Form(
                      key: formKey,
                      child: Column(
                        children: [
                          _buildTextField(nameController, "Name", Icons.person),
                          _buildTextField(emailController, "Email", Icons.email),
                          _buildTextField(
                              nationalIdController, "National ID", Icons.credit_card),
                          _buildTextField(
                              genderController, "Gender", Icons.transgender),
                          _buildTextField(passwordController, "Password",
                              Icons.lock,
                              isObscure: true),
                          _buildTextField(phoneController, "Phone", Icons.phone),
                          const SizedBox(height: 25),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              padding:
                              const EdgeInsets.symmetric(vertical: 16, horizontal: 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                BlocProvider.of<AuthCubit>(context).registercubit(
                                  name: nameController.text,
                                  email: emailController.text,
                                  nationalId: nationalIdController.text,
                                  gender: genderController.text,
                                  password: passwordController.text,
                                  phone: phoneController.text,
                                  profileImage: profileImagePath ?? "",
                                  profileImageBase64: profileImageBase64 ?? "",
                                );
                              }
                            },
                            child: state is LoadingAuth
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text("Register",
                                style: TextStyle(
                                    fontSize: 18, color: Colors.white)),
                          ),
                          const SizedBox(height: 15),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "Already have an account? Login",
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String labelText,
      IconData icon,
      {bool isObscure = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        obscureText: isObscure,
        validator: (value) =>
        value == null || value.isEmpty ? 'This field is required' : null,
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: Icon(icon, color: Colors.blue),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blueAccent),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
