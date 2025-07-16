import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../domain/models/character_model.dart';
import '../ui/detail/widgets/detail_screen.dart';
import '../ui/home/widgets/home_screen.dart';
import 'routes.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: Routes.home.path,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: Routes.home.path,
      name: Routes.home.name,
      builder: (context, state) {
        return HomeScreen(homeViewModel: GetIt.I());
      },
    ),
    GoRoute(
      path: Routes.detail.path,
      name: Routes.detail.name,
      builder: (context, state) {
        final CharacterModel character = state.extra as CharacterModel;

        return DetailScreen(
          detailViewModel: GetIt.I(),
          character: character,
        );
      },
    ),
  ],
);
