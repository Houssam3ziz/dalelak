import 'package:dalelak/core/constants/app_constants.dart';
import 'package:dalelak/core/theme/app_theme.dart';
import 'package:dalelak/core/utils/profile_validators.dart';
import 'package:dalelak/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key, required this.onSignInSuccess});

  final VoidCallback? onSignInSuccess;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  final bool _isSignInMode = true;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _submitEmailPassword(AuthCubit cubit) {
    if (_formKey.currentState?.validate() != true) return;
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (_isSignInMode) {
      cubit.signInWithEmailAndPassword(email, password);
    } else {
      cubit.signUpWithEmailAndPassword(
        email,
        password,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        phone: _phoneController.text.trim(),
        address: _addressController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated) {
          widget.onSignInSuccess?.call();
        }
        if (state.status == AuthStatus.error && state.errorMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      builder: (context, state) {
        final l10n = AppLocalizations.of(context)!;
        final isLoading = state.status == AuthStatus.loading;
        return Scaffold(
          body: SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight:
                          MediaQuery.sizeOf(context).height -
                          MediaQuery.paddingOf(context).vertical -
                          48,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Image.asset(
                            'assets/images/splash/splash-one.png',
                            width: 280,
                            height: 280,
                          ),
                          const SizedBox(height: 32),
                          Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  autocorrect: false,
                                  textInputAction: TextInputAction.next,
                                  decoration: InputDecoration(
                                    labelText: l10n.email,
                                    hintText: l10n.emailHint,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppTheme.radiusCard,
                                      ),
                                    ),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.trim().isEmpty) {
                                      return l10n.fieldRequired;
                                    }
                                    if (!ProfileValidators.isEmailValid(v)) {
                                      return l10n.invalidEmail;
                                    }
                                    return null;
                                  },
                                  enabled: !isLoading,
                                ),
                                if (!_isSignInMode) ...[
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _firstNameController,
                                    textInputAction: TextInputAction.next,
                                    decoration: InputDecoration(
                                      labelText: l10n.firstName,
                                      hintText: l10n.firstNameHint,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppTheme.radiusCard,
                                        ),
                                      ),
                                    ),
                                    validator: (v) {
                                      if (v == null || v.trim().isEmpty) {
                                        return l10n.fieldRequired;
                                      }
                                      if (!ProfileValidators.isFirstNameValid(
                                        v,
                                      )) {
                                        return l10n.nameTooLong;
                                      }
                                      return null;
                                    },
                                    enabled: !isLoading,
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _lastNameController,
                                    textInputAction: TextInputAction.next,
                                    decoration: InputDecoration(
                                      labelText: l10n.lastName,
                                      hintText: l10n.lastNameHint,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppTheme.radiusCard,
                                        ),
                                      ),
                                    ),
                                    validator: (v) {
                                      if (v == null || v.trim().isEmpty) {
                                        return l10n.fieldRequired;
                                      }
                                      if (!ProfileValidators.isLastNameValid(
                                        v,
                                      )) {
                                        return l10n.nameTooLong;
                                      }
                                      return null;
                                    },
                                    enabled: !isLoading,
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    textInputAction: TextInputAction.next,
                                    decoration: InputDecoration(
                                      labelText: l10n.phone,
                                      hintText: l10n.phoneHint,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppTheme.radiusCard,
                                        ),
                                      ),
                                    ),
                                    validator: (v) {
                                      if (v == null || v.trim().isEmpty) {
                                        return l10n.fieldRequired;
                                      }
                                      if (!ProfileValidators.isPhoneValid(v)) {
                                        return l10n.invalidPhone;
                                      }
                                      return null;
                                    },
                                    enabled: !isLoading,
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _addressController,
                                    textInputAction: TextInputAction.next,
                                    decoration: InputDecoration(
                                      labelText: l10n.address,
                                      hintText: l10n.addressHint,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppTheme.radiusCard,
                                        ),
                                      ),
                                    ),
                                    validator: (v) {
                                      if (v == null || v.trim().isEmpty) {
                                        return l10n.fieldRequired;
                                      }
                                      if (!ProfileValidators.isAddressValid(
                                        v,
                                      )) {
                                        return l10n.fieldRequired;
                                      }
                                      return null;
                                    },
                                    enabled: !isLoading,
                                  ),
                                ],
                                const SizedBox(height: 16),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  textInputAction: TextInputAction.done,
                                  onFieldSubmitted: (_) => _submitEmailPassword(
                                    context.read<AuthCubit>(),
                                  ),
                                  decoration: InputDecoration(
                                    labelText: l10n.password,
                                    hintText: l10n.passwordHint,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppTheme.radiusCard,
                                      ),
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                      ),
                                      onPressed: () => setState(
                                        () => _obscurePassword =
                                            !_obscurePassword,
                                      ),
                                    ),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.isEmpty) {
                                      return l10n.password;
                                    }
                                    if (!_isSignInMode && v.length < 6) {
                                      return l10n.passwordMinLength;
                                    }
                                    return null;
                                  },
                                  enabled: !isLoading,
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  height: AppConstants.minTouchTargetSize,
                                  child: FilledButton(
                                    onPressed: isLoading
                                        ? null
                                        : () => _submitEmailPassword(
                                            context.read<AuthCubit>(),
                                          ),
                                    style: FilledButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppTheme.radiusButton,
                                        ),
                                      ),
                                    ),
                                    child: isLoading
                                        ? const SizedBox(
                                            height: 24,
                                            width: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Text(
                                            _isSignInMode
                                                ? l10n.signIn
                                                : l10n.signUp,
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // TextButton(
                          //   onPressed: isLoading
                          //       ? null
                          //       : () => setState(
                          //           () => _isSignInMode = !_isSignInMode,
                          //         ),
                          //   child: Text(
                          //     _isSignInMode
                          //         ? l10n.dontHaveAccount
                          //         : l10n.alreadyHaveAccount,
                          //   ),
                          // ),
                          // const SizedBox(height: 24),
                          // Row(
                          //   children: [
                          //     const Expanded(child: Divider()),
                          //     Padding(
                          //       padding: const EdgeInsets.symmetric(
                          //         horizontal: 16,
                          //       ),
                          //       child: Text(
                          //         l10n.orContinueWith,
                          //         style: Theme.of(context).textTheme.bodySmall,
                          //       ),
                          //     ),
                          //     const Expanded(child: Divider()),
                          //   ],
                          // ),
                          // const SizedBox(height: 24),
                          // SizedBox(
                          //   height: AppConstants.minTouchTargetSize,
                          //   child: OutlinedButton.icon(
                          //     onPressed: isLoading
                          //         ? null
                          //         : () => context
                          //               .read<AuthCubit>()
                          //               .signInWithGoogle(),
                          //     icon: SvgPicture.asset(
                          //       'assets/images/Google_Favicon_2025.svg',
                          //       width: 24,
                          //       height: 24,
                          //     ),
                          //     label: Text(l10n.signInWithGoogle),
                          //     style: OutlinedButton.styleFrom(
                          //       shape: RoundedRectangleBorder(
                          //         borderRadius: BorderRadius.circular(
                          //           AppTheme.radiusButton,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
