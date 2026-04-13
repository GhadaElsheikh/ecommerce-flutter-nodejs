import 'package:client/common/widgets/loading.dart';
import 'package:client/core/helper/spacing.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/core/utils/auth_validators.dart';
import 'package:client/features/auth/logic/cubit/auth_cubit.dart';
import 'package:client/features/auth/logic/cubit/auth_state.dart';
import 'package:client/features/auth/ui/widgets/form_field_label.dart';
import 'package:client/features/auth/ui/widgets/logo.dart';
import 'package:client/features/auth/ui/widgets/password_form_builder_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
    required GlobalKey<FormBuilderState> formKey,
  }) : _formKey = formKey;

  final GlobalKey<FormBuilderState> _formKey;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.r),
          child: FormBuilder(
            key: _formKey,
            child: Column(
              children: [
                verticalSpace(20),
                const Logo(),
                verticalSpace(20),
                const FormFieldLabel(text: 'Name'),
                verticalSpace(5),
                const NameField(),
                verticalSpace(10),
                const FormFieldLabel(text: 'Email'),
                verticalSpace(5),
                const EmailField(),
                verticalSpace(10),
                const FormFieldLabel(text: 'Password'),
                verticalSpace(5),
                const PasswordField(),
                verticalSpace(20),
                SignUpButton(formKey: _formKey),
                verticalSpace(7),
                const LoginPrompt(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PasswordField extends StatelessWidget {
  const PasswordField({super.key});

  @override
  Widget build(BuildContext context) {
    return PasswordFormBuilderTextField(
      name: 'password',
      validator: AuthValidators.strongPassword,
    );
  }
}

class EmailField extends StatelessWidget {
  const EmailField({super.key});

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      name: 'email',
      decoration: const InputDecoration(),
      validator: AuthValidators.email,
    );
  }
}

class NameField extends StatelessWidget {
  const NameField({super.key});

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      name: 'name',
      decoration: const InputDecoration(),
      validator: AuthValidators.name,
    );
  }
}

class LoginPrompt extends StatelessWidget {
  const LoginPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account? ',
          style: TextStyles.bodyMedium,
        ),
        GestureDetector(
          onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
          child: Text(
            'Login',
            style: TextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key, required this.formKey});

  final GlobalKey<FormBuilderState> formKey;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        return ElevatedButton(
          onPressed: isLoading
              ? null
              : () {
                  if (formKey.currentState?.saveAndValidate() ?? false) {
                    final fields = formKey.currentState!.value;
                    context.read<AuthCubit>().signUp(
                      name: fields['name'] as String,
                      email: fields['email'] as String,
                      password: fields['password'] as String,
                    );
                  }
                },
          child: isLoading
              ? const Loading(
                  size: 20,
                )
              : const Text('Sign Up'),
        );
      },
    );
  }
}
