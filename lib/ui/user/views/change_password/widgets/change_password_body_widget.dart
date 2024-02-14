// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:thuprai/base/base.dart';
// import 'package:thuprai/ui/user/views/change_password/view_model/change_password_viewmodel.dart';
// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';

// /// A widget that provides the body of the change password view.
// ///
// /// It includes a form with fields for "Current Password", "New Password", and "Confirm New Password", and a "Submit" button.
// class ChangePasswordBodyWidget
//     extends ViewModelWidget<ChangePasswordViewModel> {
//   /// Creates a ChangePasswordBodyWidget widget.
//   const ChangePasswordBodyWidget({Key? key}) : super(key: key, reactive: true);

//   @override
//   Widget build(BuildContext context, ChangePasswordViewModel viewModel) {
//     return SingleChildScrollView(
//       child: Form(
//         key: viewModel.formKey,
//         child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
//           UIHelper.verticalSpace(0.15.sh),
//           ThupraiLogoWidget(
//             height: 0.075.sh,
//           ),
//           UIHelper.verticalSpace(0.05.sh),
//           BaseTextField(
//             validator: (value) =>
//                 Validators.minCount(value: value, minCount: 8),
//             controller: viewModel.currentPasswordController,
//             suffixIcon: IconButton(
//                 onPressed: () => viewModel.changeCurrentPasswordObscureness(),
//                 icon: Icon(viewModel.isCurrentPasswordObscure
//                     ? Icons.visibility_outlined
//                     : Icons.visibility_off_outlined)),
//             obscureText: viewModel.isCurrentPasswordObscure,
//             labelText: "Current Password",
//           ),
//           BaseTextField(
//             validator: (value) =>
//                 Validators.minCount(value: value, minCount: 8),
//             controller: viewModel.newPasswordController,
//             suffixIcon: IconButton(
//                 onPressed: () => viewModel.changeNewPasswordObscureness(),
//                 icon: Icon(viewModel.isNewPasswordObscure
//                     ? Icons.visibility_outlined
//                     : Icons.visibility_off_outlined)),
//             obscureText: viewModel.isNewPasswordObscure,
//             labelText: "New Password",
//           ),
//           BaseTextField(
//             validator: (value) =>
//                 Validators.minCount(value: value, minCount: 8),
//             controller: viewModel.reNewPasswordController,
//             suffixIcon: IconButton(
//                 onPressed: () => viewModel.changeReNewPasswordObscureness(),
//                 icon: Icon(viewModel.isReNewPasswordObscure
//                     ? Icons.visibility_outlined
//                     : Icons.visibility_off_outlined)),
//             obscureText: viewModel.isReNewPasswordObscure,
//             labelText: "Confirm New Password",
//           ),
//           UIHelper.verticalSpaceMedium,
//           PrimaryButton(
//               label: "Submit",
//               onPressed: () => viewModel.onSubmitButtonClicked())
//         ]),
//       ),
//     );
//   }
// }
