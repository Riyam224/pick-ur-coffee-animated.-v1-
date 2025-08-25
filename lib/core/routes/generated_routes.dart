import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pick_ur_coffee/core/routes/app_routes.dart';
import 'package:pick_ur_coffee/features/details/views/details_view.dart';
import 'package:pick_ur_coffee/features/home/views/home_view.dart';

class RouteGenerator {
  static GoRouter mainRoutingInOurApp = GoRouter(
    errorBuilder: (context, state) =>
        const Scaffold(body: Center(child: Text('404 Not Found'))),
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.home,
        builder: (context, state) => const HomeView(),
      ),

      GoRoute(
        path: AppRoutes.details,
        name: AppRoutes.details,
        builder: (context, state) => const DetailsView(),
      ),
    ],
  );
}
