import 'package:client/core/helper/app_regex.dart';
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class AuthValidators {
  AuthValidators._();

  static FormFieldValidator<String> _trim(
    FormFieldValidator<String> validator,
  ) {
    return (value) => validator(value?.trim());
  }

  static FormFieldValidator<String> get email => _trim(
    FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: 'Email is required'),
      FormBuilderValidators.email(errorText: 'Enter a valid email address'),
    ]),
  );

  static FormFieldValidator<String> get loginPassword =>
      FormBuilderValidators.required(errorText: 'Password is required');

  static FormFieldValidator<String> get strongPassword => _trim(
    FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: 'Password is required'),
      FormBuilderValidators.minLength(
        8,
        errorText: 'Must be at least 8 characters',
      ),
      FormBuilderValidators.match(
        AppRegex.hasUppercase,
        errorText: 'Must contain an uppercase letter',
      ),
      FormBuilderValidators.match(
        AppRegex.hasLowercase,
        errorText: 'Must contain a lowercase letter',
      ),
      FormBuilderValidators.match(
        AppRegex.hasNumber,
        errorText: 'Must contain a number',
      ),
      FormBuilderValidators.match(
        AppRegex.hasSpecialCharacter,
        errorText: 'Must contain a special character',
      ),
    ]),
  );

  static FormFieldValidator<String> get name => _trim(
    FormBuilderValidators.compose([
      FormBuilderValidators.required(errorText: 'Name is required'),
      FormBuilderValidators.minLength(
        3,
        errorText: 'At least 3 characters',
      ),
      FormBuilderValidators.maxLength(
        50,
        errorText: 'Max 50 characters',
      ),
    ]),
  );
}
