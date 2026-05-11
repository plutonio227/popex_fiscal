import 'package:flutter/material.dart';
import 'core/app_router.dart';

void main() {
  runApp(const PopexFiscalApp());
}

class PopexFiscalApp extends StatelessWidget {
  const PopexFiscalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router( // Mudamos para .router
      routerConfig: appRouter, // Conectamos nosso arquivo de rotas
      title: 'Popex Fiscal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF4500)),
        useMaterial3: true,
      ),
    );
  }
}