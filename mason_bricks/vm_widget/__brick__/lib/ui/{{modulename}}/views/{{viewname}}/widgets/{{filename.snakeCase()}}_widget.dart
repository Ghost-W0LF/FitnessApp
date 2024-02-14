import '../view_model/{{viewname.lowerCase()}}_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';


class {{filename.pascalCase()}}Widget extends ViewModelWidget<{{viewname.pascalCase()}}ViewModel> {
  const {{filename.pascalCase()}}Widget({Key? key}) : super(key: key,reactive: {{isreactive}});

  @override
  Widget build(BuildContext context,{{viewname.pascalCase()}}ViewModel viewModel) {
    return Container(
    );
  }
}
