import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'services/api_service.dart';
import 'ui/theme/app_theme.dart';
import 'viewmodel/auth_viewmodel.dart';
import 'viewmodel/home_viewmodel.dart';
import 'navigation/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://nvzaykkcnhyyxqxzryhg.supabase.co',
    publishableKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im52emF5a2tjbmh5eXhxeHpyeWhnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzk5OTUxMjIsImV4cCI6MjA5NTU3MTEyMn0.4L_zTZswWIpRL0BqfWjpW2KjhaPF35aCde6zYm5rSrk',
  );
  final supabaseService = SupabaseService(Supabase.instance.client);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel(supabaseService)),
        ChangeNotifierProxyProvider<AuthViewModel, HomeViewModel>(
          create: (_) => HomeViewModel(supabaseService),
          update: (_, auth, __) => HomeViewModel(auth.api),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Caja Tacna Clientes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login,
      routes: AppRoutes.routes,
    );
  }
}
