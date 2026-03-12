import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/bolt_theme.dart';
import 'shared/providers/ride_provider.dart';

class BoltApp extends StatelessWidget {
  const BoltApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RideProvider()),
      ],
      child: MaterialApp.router(
        title: 'Bolt',
        debugShowCheckedModeBanner: false,
        theme: BoltTheme.light,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
