import 'package:injectable/injectable.dart';
import '{{featurename.lowerCase()}}_repository.dart';

@lazySingleton
class {{featurename.pascalCase()}}RepositoryImpl implements {{featurename.pascalCase()}}Repository{

  @disposeMethod
  void dispose() {}
}
