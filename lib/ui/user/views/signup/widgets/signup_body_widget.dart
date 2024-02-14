// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:thuprai/base/base.dart';
// import 'package:thuprai/ui/user/views/signup/view_model/signup_viewmodel.dart';
// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';

// /// A widget that provides the body of the signup view.
// ///
// /// It includes a form with fields for "Full Name", "Email", and "Password", and a "Sign Up" button.
// class SignupBodyWidget extends ViewModelWidget<SignupViewModel> {
//   /// Creates a SignupBodyWidget widget.
//   const SignupBodyWidget({Key? key}) : super(key: key, reactive: false);

//   @override
//   Widget build(BuildContext context, SignupViewModel viewModel) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(40),
//         child: Form(
//           key: viewModel.formKey,
//           child: Column(
//             children: [
//               UIHelper.verticalSpace(0.03.sh),
//               ThupraiLogoWidget(
//                 height: 0.2.sh,
//                 width: 0.4.sw,
//               ),
//               BaseTextField(
//                 labelText: "Full Name",
//                 validator: (value) => Validators.notEmptyOrNull(value: value),
//                 key: const ValueKey("fullNameField"),
//                 controller: viewModel.fullNameController,
//               ),
//               UIHelper.verticalSpaceXXSmall,
//               BaseTextField(
//                 labelText: "Email",
//                 validator: (value) => Validators.emailValidation(value: value),
//                 key: const ValueKey("emailField"),
//                 controller: viewModel.emailController,
//               ),
//               UIHelper.verticalSpaceXXSmall,
//               BaseTextField(
//                 obscureText: true,
//                 labelText: "Password",
//                 validator: (value) =>
//                     Validators.minCount(minCount: 8, value: value),
//                 key: const ValueKey("passwordField"),
//                 controller: viewModel.passwordController,
//               ),
//               UIHelper.verticalSpaceSmall,
//               PrimaryButton(
//                   key: const ValueKey("signupButton"),
//                   label: "Sign Up",
//                   onPressed: () => viewModel.onSignupButtonClick()),
//               UIHelper.verticalSpaceMedium,
//               const BodyTextWidget(text: "Already a user?"),
//               TextButton(
//                   onPressed: () {},
//                   child: TitleTextWidget(
//                       color: AppTheme.primaryColorDark(context),
//                       text: "Log In"))
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
