import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/theme.dart';
import 'providers/app_provider.dart';
import 'screens/login_screen.dart';
import 'models/user.dart';
import 'screens/client/home_screen.dart';
import 'screens/seller/seller_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: Consumer<AppProvider>(
        builder: (context, auth, _) {
          return MaterialApp(
            title: 'Alpa 96 Car Trading',
            theme: AppTheme.lightTheme,
            debugShowCheckedModeBanner: false,
            home: _getHome(auth.currentUser),
          );
        },
      ),
    );
  }

  Widget _getHome(User? user) {
    if (user == null) {
      return const LoginScreen();
    }
    if (user.role == UserRole.seller) {
      return const SellerHomeScreen();
    }
    return const ClientHomeScreen();
  }
}
