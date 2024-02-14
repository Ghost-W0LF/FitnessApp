// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:thuprai/base/base.dart';
// import 'package:thuprai/ui/user/views/forgot_password/view_model/forgot_password_viewmodel.dart';
// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';

// /// A widget that provides the body of the forgot password view.
// ///
// /// It includes a form with a field for "Email" and a "Submit" button.
// class ForgotPasswordBodyWidget
//     extends ViewModelWidget<ForgotPasswordViewModel> {
//   /// Creates a ForgotPasswordBodyWidget widget.
//   const ForgotPasswordBodyWidget({Key? key}) : super(key: key, reactive: false);

//   @override
//   Widget build(BuildContext context, ForgotPasswordViewModel viewModel) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: UIHelper.paddingAll(spacing: Spacing.medium),
//         child: Form(
//           key: viewModel.formKey,
//           child: Column(
//             children: [
//               UIHelper.verticalSpace(0.3.sh),
//               ThupraiLogoWidget(
//                 width: 0.5.sw,
//                 height: 0.1.sh,
//               ),
//               const Center(
//                 child: BodyTextWidget(
//                     text: "Please type in your email to change password"),
//               ),
//               BaseTextField(
//                 validator: (value) => Validators.emailValidation(value: value),
//                 labelText: "Email",
//                 key: const ValueKey("emailField"),
//                 controller: viewModel.emailController,
//               ),
//               PrimaryButton(
//                   key: const ValueKey("submitButton"),
//                   label: "Submit",
//                   onPressed: () => viewModel.onSubmitButtonClicked())
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
