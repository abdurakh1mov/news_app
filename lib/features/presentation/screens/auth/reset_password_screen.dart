import 'package:news_app/core/utils/all_imports.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  static BlocProvider<ResetPasswordCubit> provider() {
    return BlocProvider<ResetPasswordCubit>(
      create: (context) => getIt<ResetPasswordCubit>(),
      child: const ResetPasswordScreen(),
    );
  }

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Scaffold(
      appBar: AppBar(title: Text(tr.resetPassword)),
      body: BlocListener<ResetPasswordCubit, ResetPasswordState>(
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
                const SnackBar(content: Text("Reset password suuuuuuuuccess")),
              );
              getIt<CheckAuthCubit>().loggedIn();
              context.goNamed(RouteNames.search);
            },
          );
        },
        child: Column(
          children: [
            50.gapY,
            CustomTextField(
              hintText: tr.email,
              controller: emailController,
              focusNode: emailFocusNode,
            ),
            32.gapY,
            BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
              builder: (context, state) {
                return MainButton(
                  isLoading: state.maybeWhen(
                    loading: () => true,
                    orElse: () => false,
                  ),
                  onPressed: () {
                    context.read<ResetPasswordCubit>().resetPassword(
                      email: emailController.text,
                    );
                  },
                  title: tr.send,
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
