import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thesis_hub/core/di/injection.dart';
import 'package:thesis_hub/features/auth/presentation/providers/auth_provider.dart';

import 'features/auth/presentation/screens/login_screen.dart';

void main() {

  configureDependencies();
  runApp(
    ProviderScope(
      child: MyApp(),
    )
  );

}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    return MaterialApp(
      title: 'Luận Văn Tốt Nghiệp',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: auth == null ? LoginScreen() : LoginScreen()
    );
  }
}