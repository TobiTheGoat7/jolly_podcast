import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jolly_podcast_app/features/auth/presentation/phone_login_screen.dart';
import 'package:jolly_podcast_app/features/podcasts/presentation/podcast_list_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        "/": (_) => PhoneLoginScreen(),
        "/podcasts": (_) => PodcastListScreen(),
      },
    );
  }
}
