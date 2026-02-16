import 'package:news_app/core/utils/all_imports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static MultiBlocProvider provider() {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<LoginCubit>()),
        BlocProvider(create: (context) => getIt<GoogleSignInCubit>()),
      ],
      child: const LoginScreen(),
    );
  }

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    final style = context.appTypography;
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.login, style: style.w700f16.copyWith(fontSize: 24.o)),
      ),
      body: BlocListener<LoginCubit, LoginState>(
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
                const SnackBar(content: Text("Login suuuuuuuuccess")),
              );
              getIt<CheckAuthCubit>().loggedIn();
              context.goNamed(RouteNames.search);
            },
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomTextField(
              hintText: tr.email,
              controller: emailController,
              focusNode: emailFocusNode,
            ),
            16.gapY,
            CustomInkwell(
              alignment: Alignment.centerRight,
              text: tr.resetPassword,
              onTap: () {
                context.pushNamed(RouteNames.resetPassword);
              },
            ),
            8.gapY,
            CustomPasswordTextField(
              hintText: tr.password,
              controller: passwordController,
              focusNode: passwordFocusNode,
            ),
            24.gapY,
            BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                return MainButton(
                  isLoading: state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  ),
                  onPressed: () {
                    context.read<LoginCubit>().login(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                  },
                  title: tr.login,
                );
              },
            ),
            24.gapY,
            CustomInkwell(
              text: tr.signup,
              onTap: () {
                context.pushNamed(RouteNames.signUp);
              },
            ),
            48.gapY,
            Text(tr.continueWithGoogle, style: style.w500f14),
            10.gapY,
            BlocBuilder<GoogleSignInCubit, GoogleSignInState>(
              builder: (context, state) {
                return CircleAnimatedButton(
                  onTap: () {
                    context.read<GoogleSignInCubit>().signInWithGoogle();
                  },
                  child: SizedBox(
                    height: 30.h,
                    width: 30.w,
                    child: Assets.icons.google.svg(),
                  ),
                );
              },
            ),
          ],
        ).paddingSymmetric(horizontal: 16.w),
      ),
    );
  }
}
