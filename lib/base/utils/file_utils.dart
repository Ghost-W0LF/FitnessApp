import 'dart:io';
import 'package:community_alarm/base/base.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class FileUtils {
  static Future<String?> getFileNameWithExtension(File file) async {
    if (await file.exists()) {
//To get file name without extension
//path.basenameWithoutExtension(file.path);

//return file with file extension
      return path.basename(file.path);
    } else {
      return null;
    }
  }

  static Future<String> getInternalAppDirectoryPath() async {
    Directory appDocDir = await getApplicationDocumentsDirectory();
    String dirPath = "${appDocDir.path}/${Constants.pubFolderName}";
    if (Platform.isIOS) dirPath = appDocDir.path;
    if (Platform.isAndroid) await Directory(dirPath).create();
    return dirPath;
  }

  static Future<String> getExternalAppDirectoryPath() async {
    Directory? appDocDir;
    if (Platform.isAndroid) {
      appDocDir = await getExternalStorageDirectory();
    } else {
      appDocDir = await getApplicationDocumentsDirectory();
    }
    if (appDocDir == null) return "";
    String dirPath = "${appDocDir.path}/${Constants.pubFolderName}";
    if (Platform.isIOS) dirPath = appDocDir.path;
    if (Platform.isAndroid) await Directory(dirPath).create();
    return dirPath;
  }
}
