import 'package:client/core/router/app_routes.dart';
import 'package:client/core/utils/show_app_snack.dart';
import 'package:client/features/auth/logic/cubit/auth_cubit.dart';
import 'package:client/features/auth/logic/cubit/auth_state.dart';
import 'package:client/features/auth/ui/widgets/login_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormBuilderState> _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            failure: (message) {
              showAppSnack(context, message);
            },
            success: (user, accessToken, refreshToken) {
              Navigator.pushReplacementNamed(context, AppRoutes.shell);
            },
          );
        },
        child: LoginForm(formKey: _formKey),
      ),
    );
  }
}
