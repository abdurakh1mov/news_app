import 'package:news_app/core/utils/all_imports.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static BlocProvider<RegisterCubit> provider() {
    return BlocProvider<RegisterCubit>(
      create: (context) => getIt<RegisterCubit>(),
      child: const SignUpScreen(),
    );
  }

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatPasswordController =
      TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode repeatPasswordFocusNode = FocusNode();
  @override
  void initState() {
    passwordController.addListener(() {
      setState(() {});
    });
    repeatPasswordController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final style = context.appTypography;
    final tr = context.tr;
    final password = passwordController.text;
    final repeatPassword = repeatPasswordController.text;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          tr.signUpScreen,
          style: style.w700f16.copyWith(fontSize: 24.o),
        ),
      ),
      body: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {
          state.maybeWhen(
            orElse: () {},
            error: (message) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(message)));
            },
            success: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Register suuuuuuuuccess")),
              );
              getIt<CheckAuthCubit>().loggedIn();
              context.goNamed(RouteNames.search);
            },
          );
        },
        child: Column(
          children: [
            30.gapY,
            CustomTextField(
              hintText: tr.email,
              controller: emailController,
              focusNode: emailFocusNode,
            ),
            16.gapY,
            CustomPasswordTextField(
              controller: passwordController,
              focusNode: passwordFocusNode,
              hintText: tr.password,
            ),
            16.gapY,
            CustomPasswordTextField(
              controller: repeatPasswordController,
              focusNode: repeatPasswordFocusNode,
              hintText: tr.repeatPassword,
            ),
            16.gapY,
            RequirementsPassword(
              password: password,
              repeatPassword: repeatPassword,
            ),
            48.gapY,
            BlocBuilder<RegisterCubit, RegisterState>(
              builder: (context, state) {
                return MainButton(
                  isLoading: state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  ),
                  onPressed: () {
                    context.read<RegisterCubit>().register(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                  },
                  isDisabled:
                      !(password.length >= 8 &&
                          password.contains(RegExp(r'[A-Z]')) &&
                          password.contains(RegExp(r'[0-9]')) &&
                          password.isNotEmpty &&
                          password == repeatPassword),
                  title: tr.signup,
                  verticalPadding: 16,
                );
              },
            ),
          ],
        ).paddingSymmetric(horizontal: 16.w),
      ),
    );
  }
}

class RequirementsPassword extends StatelessWidget {
  const RequirementsPassword({
    super.key,
    required this.password,
    required this.repeatPassword,
  });
  final String password;
  final String repeatPassword;
  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Column(
      children: [
        buildRequirementItem(tr.atLeast8Chars, password.length >= 8),
        8.gapY,
        buildRequirementItem(
          tr.includeUppercase,
          password.contains(RegExp(r'[A-Z]')),
        ),
        8.gapY,
        buildRequirementItem(
          tr.includeNumber,
          password.contains(RegExp(r'[0-9]')),
        ),
        8.gapY,
        buildRequirementItem(
          tr.passwordMatch,
          password.isNotEmpty && password == repeatPassword,
        ),
      ],
    );
  }

  Widget buildRequirementItem(String text, bool isMet) {
    final color = isMet ? Colors.green : Colors.red;
    return Row(
      children: [
        Icon(isMet ? Icons.check : Icons.cancel_sharp, size: 16, color: color),
        8.gapX,
        Text(text),
      ],
    );
  }
}
