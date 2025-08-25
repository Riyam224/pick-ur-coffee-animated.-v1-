import 'package:flutter/material.dart';
import 'package:pick_ur_coffee/core/routes/generated_routes.dart';

void main() {
  runApp(const PickUrCoffee());
}

class PickUrCoffee extends StatelessWidget {
  const PickUrCoffee({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: RouteGenerator.mainRoutingInOurApp,
    );
  }
}
