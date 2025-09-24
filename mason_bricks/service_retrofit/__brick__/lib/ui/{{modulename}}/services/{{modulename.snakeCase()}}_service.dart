import 'package:community_alarm/network/network.dart';
import 'package:injectable/injectable.dart';

part '{{modulename}}_service.g.dart';

/// {{modulename.pascalCase()}}Service for module {{modulename}}
/// 
/// Register this service in base_locator.dart otherwise it will not work
@lazySingleton
@RestApi()
abstract class {{modulename.pascalCase()}}Service{
  @factoryMethod factory {{modulename.pascalCase()}}Service(Dio dio) = _{{modulename.pascalCase()}}Service;

}