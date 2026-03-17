// lib/core/routing/app_router.dart
//
// Central GoRouter configuration.
// Add new GoRoute entries as you add features.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../di/injection.dart';import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.posts,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: Routes.posts,
        builder: (context, state) => ChangeNotifierProvider(
          create: (_) => getIt<PostsViewModel>()..loadPosts(),
          child: const PostsView(),
        ),
      ),

      // ── Add new routes below ───────────────────────────────────
      // GoRoute(
      //   path: Routes.postDetail,
      //   builder: (context, state) {
      //     final id = int.parse(state.pathParameters['id']!);
      //     return PostDetailView(postId: id);
      //   },
      // ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('No route found for: ${state.uri}'),
      ),
    ),
  );

  // ── Static navigation helpers ────────────────────────────────
  static void go(String path, {Object? extra}) => router.go(path, extra: extra);

  static void push(String path, {Object? extra}) =>
      router.push(path, extra: extra);

  static void pop() => router.pop();
}
