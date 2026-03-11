import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/providers/user_provider.dart';
import 'core/providers/content_provider.dart';
import 'core/services/storage_service.dart';
import 'core/services/audio_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  // Status bar style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  // Initialise services
  await StorageService.init();
  await AudioService.init();

  // Load user from storage before first frame
  final userProvider = UserProvider();
  await userProvider.loadFromStorage();

  final contentProvider = ContentProvider();
  if (userProvider.user != null) {
    contentProvider.setLanguage(userProvider.user!.langCode);
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: userProvider),
        ChangeNotifierProvider.value(value: contentProvider),
      ],
      child: const DesiDictionaryApp(),
    ),
  );
}
