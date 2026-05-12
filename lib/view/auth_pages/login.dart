import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_application/provider/auth_provider.dart';
import 'package:task_manager_application/theme/text_styles_extension.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  bool _obscure = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _userController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: Image.asset(
                          'assets/images/app_logo.png',
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 20),
                      //
                      //----------------- This is the HEADING (App Name) --------------
                      //
                      Text("Welcome back", style: context.body),
                      Text("Task Setter", style: context.heading),
                      SizedBox(height: 50),
                      //
                      //------------------ This is the EMAIL section ------------------
                      //
                      TextFormField(
                        controller: _userController,
                        decoration: InputDecoration(labelText: 'email'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          if (!value.contains('@')) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 12),
                      //
                      //------------------ This is the PASSWORD section ----------------
                      //
                      TextFormField(
                        controller: _passController,
                        decoration: InputDecoration(
                          labelText: 'Password',

                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscure = !_obscure;
                              });
                            },
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 20,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withOpacity(0.6),
                            ),
                          ),
                        ),
                        obscureText: _obscure,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.length < 6) {
                            return "Minimum 6 characters required";
                          }
                          return null;
                        },
                      ),

                      if (authProvider.errorMessage.isNotEmpty)
                        Text(
                          authProvider.errorMessage,
                          style: const TextStyle(color: Colors.red),
                        ),
                      SizedBox(height: 50),
                      //
                      //---------------- This is the LOGIN BUTTON section --------------
                      //
                      authProvider.isLoading
                          ? const CircularProgressIndicator()
                          : ElevatedButton(
                              onPressed: () async {
                                if (!_formKey.currentState!.validate()) return;
                                final success = await context
                                    .read<AuthProvider>()
                                    .login(
                                      _userController.text.trim(),
                                      _passController.text.trim(),
                                    );
                                if (success && context.mounted) {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/dashboard',
                                  );
                                }
                              },
                              child: Text("Login"),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
