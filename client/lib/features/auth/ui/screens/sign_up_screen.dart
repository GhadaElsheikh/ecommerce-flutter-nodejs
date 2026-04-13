import 'package:client/core/router/app_routes.dart';
import 'package:client/core/utils/show_app_snack.dart';
import 'package:client/features/auth/logic/cubit/auth_cubit.dart';
import 'package:client/features/auth/logic/cubit/auth_state.dart';
import 'package:client/features/auth/ui/widgets/sign_up_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final GlobalKey<FormBuilderState> _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign up'),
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
        child: SignUpForm(formKey: _formKey),
      ),
    );
  }
}
