import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../routes/app_routes.dart';
import '../auth_provider.dart';
import '../../data/services/auth_service.dart';
import '../../../../core/storage/app_prefs.dart';


class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              Text(
                "Welcome Back",
                style: TextStyle(
                  color: colors.onBackground,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Login to continue listening",
                style: TextStyle(color: colors.onBackground.withOpacity(0.7)),
              ),

              const SizedBox(height: 40),

              _premiumField("Email", emailController, false),
              _premiumField("Password", passController, true),

              Row(
                children: [
                  Checkbox(
                    value: rememberMe,
                    activeColor: colors.primary,
                    onChanged: (v) => setState(() => rememberMe = v ?? false),
                  ),
                  Text(
                    "Remember Me",
                    style: TextStyle(color: colors.onSurface.withOpacity(0.7)),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot Password ?",
                      style: TextStyle(color: colors.primary),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              _greenButton("LOGIN", () async{
                //print("Login");
                final authService = ref.read(authServiceProvider);

                try {
                  final response = await authService.login(
                    email: emailController.text.trim(),
                    password: passController.text.trim(),
                  );

                  if (response.success == "1" && response.loginSuccess == "1") {
                    await AppPrefs.saveUser(
                      userId: response.userId,
                      userName: response.userName,
                      email: response.email,
                      phone: response.phone,
                      image: response.image,
                      session: response.userSessionName,
                    );

                    if (!response.isDeviceLimitReached) {
                      Navigator.pushReplacementNamed(context, "/root");
                    } else {
                      Navigator.pushNamed(context, "/loggedDevices");
                    }
                  } else {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(response.message)));
                  }
                } catch (e) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text("Login failed")));
                }
              }),

              const SizedBox(height: 16),

              _darkButton("LOGIN WITH GOOGLE", () {
                print("Google login");
              }),

              const SizedBox(height: 20),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.signup);
                  },
                  child: Text(
                    "Create New Account",
                    style: TextStyle(color: colors.primary),
                  ),
                ),
              ),

              Center(
                child: TextButton(
                  onPressed: () {
                    print("Guest");
                  },
                  child: Text(
                    "Continue as Guest",
                    style:
                    TextStyle(color: colors.onSurface.withOpacity(0.6)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ FULLY THEME-AWARE INPUT FIELD
  Widget _premiumField(
      String hint, TextEditingController c, bool isPass) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: c,
        obscureText: isPass,
        style: TextStyle(color: colors.onSurface), // ✅ text color
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: colors.onSurface.withOpacity(0.5), // ✅ hint color
          ),
          filled: true,
          fillColor: colors.surface, // ✅ field background
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ✅ THEME-SAFE PRIMARY BUTTON
  Widget _greenButton(String text, VoidCallback onTap) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary, // ✅ theme primary
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // ✅ THEME-SAFE OUTLINE BUTTON
  Widget _darkButton(String text, VoidCallback onTap) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: colors.onSurface.withOpacity(0.3)),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: TextStyle(color: colors.onSurface),
        ),
      ),
    );
  }
}
