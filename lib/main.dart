import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_router.dart';
import 'core/theme/app_theme.dart';
import 'providers/search_provider.dart';
import 'providers/wishlist_provider.dart';
import 'providers/booking_provider.dart';
import 'providers/user_provider.dart';

void main() {
  runApp(const GetOnDialStaysApp());
}

class GetOnDialStaysApp extends StatelessWidget {
  const GetOnDialStaysApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SearchProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp.router(
        title: 'GetOnDial Stays',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        routerConfig: appRouter,
      ),
    );
  }
}
