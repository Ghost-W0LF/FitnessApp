import 'package:url_launcher/url_launcher.dart';

class UrlLauncher {
  UrlLauncher._();

  static void launch(String uri) async {
    // if(await canLaunchUrl(uri))
    await launchUrl(Uri.parse(uri));
  }
}
