import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'core/theme/app_theme.dart';
import 'presentation/localization/app_localizations.dart';
import 'presentation/providers/user_provider.dart';
import 'presentation/screens/auth_screen.dart';
import 'presentation/screens/home_screen.dart'; // ← NOUVEAU
import 'presentation/screens/eco_chatbot_screen.dart'; // ← NOUVEAU
import 'data/models/user_model.dart'; // ← IMPORT AJOUTÉ
import 'presentation/providers/user_provider.dart'; //
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'الطبيعة الخضراء - Nature Verte',
        debugShowCheckedModeBanner: false,

        // Configuration langue arabe
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          Locale('ar'), // Arabe
        ],
        locale: Locale('ar'),

        // Direction RTL pour l'arabe
        theme: AppTheme.lightTheme,

        home: AppStartupScreen(),
      ),
    );
  }
}

class AppStartupScreen extends StatefulWidget {
  @override
  _AppStartupScreenState createState() => _AppStartupScreenState();
}

class _AppStartupScreenState extends State<AppStartupScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  void _initializeApp() async {
    // Vérifier si un utilisateur existe déjà
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString('current_user');

    await Future.delayed(Duration(seconds: 2)); // Écran de démarrage

    if (userData != null) {
      // Utilisateur existe → Aller directement au Home Screen
      final userMap = jsonDecode(userData);
      final user = UserModel(
        id: userMap['id'],
        name: userMap['name'],
        age: userMap['age'],
        level: userMap['level'] ?? 1,
        points: userMap['points'] ?? 0,
        treesPlanted: userMap['treesPlanted'] ?? 0,
        trashCollected: userMap['trashCollected'] ?? 0,
        createdAt: DateTime.fromMillisecondsSinceEpoch(userMap['createdAt']),
      );

      // Charger l'utilisateur dans le Provider
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.setUser(user);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()), // ← CHANGEMENT ICI
      );
    } else {
      // Aucun utilisateur → Aller à l'authentification
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => AuthScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo temporaire
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.eco,
                  color: Colors.white,
                  size: 60,
                ),
              ),
              SizedBox(height: 30),
              Text(
                'الطبيعة الخضراء',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),
              Text(
                'Nature Verte',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.green[600],
                ),
              ),
              SizedBox(height: 20),
              CircularProgressIndicator(
                color: Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }
}