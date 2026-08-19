import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart'; 
import 'firebase_options.dart';                  
import 'blocs/movie_bloc.dart';
import 'services/theme_service.dart';
import 'services/app_localizations.dart';
import 'screens/welcome_home_screen.dart';

void main() async { // Thêm async ở đây
  // BẮT BUỘC: Đảm bảo Flutter Binding sẵn sàng
  WidgetsFlutterBinding.ensureInitialized();

  // BẮT BUỘC: Khởi tạo kết nối Firebase với dự án
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AppLanguage()),
        BlocProvider(create: (_) => MovieBloc()..add(FetchMoviesEvent())),
      ],
      child: const CinemaPulseApp(),
    ),
  );
}

class CinemaPulseApp extends StatelessWidget {
  const CinemaPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, AppLanguage>(
      builder: (context, themeProvider, appLanguage, _) {
        return MaterialApp(
          title: 'Cinema Pulse',
          debugShowCheckedModeBanner: false,
          theme: ThemeProvider.lightTheme, 
          darkTheme: ThemeProvider.darkTheme,
          themeMode: themeProvider.themeMode, 
          locale: appLanguage.currentLocale,   
          home: const WelcomeHomeScreen(),
        );
      },
    );
  }
}