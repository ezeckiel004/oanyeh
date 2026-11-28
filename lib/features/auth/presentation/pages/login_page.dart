import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/auth_input_validators.dart';
import '../providers/auth_notifier.dart';
import '../widgets/auth_feedback_banner.dart';

/// Email + password login page.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  static const Key emailFieldKey = Key('login_email_field');
  static const Key passwordFieldKey = Key('login_password_field');
  static const Key submitButtonKey = Key('login_submit_button');
  static const Key verifyEmailActionKey = Key('login_verify_email_action');

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final success = await ref.read(authNotifierProvider.notifier).login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

    if (success && mounted) {
      final session = ref.read(authNotifierProvider).session;
      final destination = (session?.user.hasCompletedProfile ?? false)
          ? AppRoutes.discovery
          : AppRoutes.profileSetup;
      context.go(destination);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final authState = ref.watch(authNotifierProvider);
    final failure = authState.failure;
    final showVerifyEmailShortcut = failure is ApiFailure &&
        failure.code == ApiErrorCode.forbidden;
    final errorMessage = failure == null
        ? null
        : (failure is ApiFailure && failure.code == ApiErrorCode.unauthorized)
            ? l10n.authLoginInvalidCredentials
            : failure.toLocalizedMessage(l10n);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: l10n.commonBack,
          onPressed: () {
            ref.read(authNotifierProvider.notifier).clearFeedback();
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.welcome);
            }
          },
        ),
        title: Text(l10n.appTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.authLoginTitle,
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.authLoginSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.bordeaux,
                  ),
                ),
                if (errorMessage != null) ...<Widget>[
                  const SizedBox(height: 16),
                  AuthFeedbackBanner(
                    message: errorMessage,
                    tone: AuthBannerTone.error,
                    actionLabel: showVerifyEmailShortcut
                        ? l10n.authLoginVerifyEmailAction
                        : null,
                    onActionPressed: showVerifyEmailShortcut
                        ? () {
                            ref
                                .read(authNotifierProvider.notifier)
                                .clearFeedback();
                            context.push(
                              AppRoutes.verifyEmail,
                              extra: _emailController.text.trim(),
                            );
                          }
                        : null,
                  ),
                ],
                const SizedBox(height: 22),
                TextFormField(
                  key: LoginPage.emailFieldKey,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  decoration: InputDecoration(
                    labelText: l10n.authRegisterEmailLabel,
                    hintText: l10n.authRegisterEmailHint,
                  ),
                  validator: (String? value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return l10n.authValidationEmailRequired;
                    }
                    if (!AuthInputValidators.isValidEmail(trimmed)) {
                      return l10n.authValidationEmailInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  key: LoginPage.passwordFieldKey,
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: l10n.authRegisterPasswordLabel,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                      tooltip: _obscurePassword
                          ? l10n.authShowPassword
                          : l10n.authHidePassword,
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                  ),
                  validator: (String? value) {
                    if ((value ?? '').isEmpty) {
                      return l10n.authValidationPasswordRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                OanyehButton(
                  key: LoginPage.submitButtonKey,
                  label: l10n.authLoginSubmit,
                  isLoading: authState.isLoading,
                  onPressed: _submit,
                ),
                const SizedBox(height: 14),
                Center(
                  child: TextButton(
                    onPressed: () {
                      ref.read(authNotifierProvider.notifier).clearFeedback();
                      context.go(AppRoutes.register);
                    },
                    child: Text(l10n.authLoginNoAccount),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
