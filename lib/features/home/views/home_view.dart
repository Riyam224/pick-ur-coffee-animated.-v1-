import 'package:flutter/material.dart';
import 'package:pick_ur_coffee/core/models/coffee_drinks_models.dart';
import 'package:pick_ur_coffee/features/home/widgets/drinks.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  ScrollController controller = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Menu',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            Icon(Icons.shopping_bag_outlined, size: 30, color: Colors.brown),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // todo another animated builder _________________________
            // Expanded(
            //   child: ListView.builder(
            //     controller: controller,
            //     itemCount: CoffeeDrinks.drinks.length,
            //     itemBuilder: (context, index) => AnimatedBuilder(
            //       animation: controller,
            //       builder: (context, child) {
            //         return Transform.scale(
            //           origin: const Offset(0, 0.5),
            //           scale: 1 - (controller.offset / 1000).clamp(0, 1),
            //           alignment: Alignment.topCenter,
            //           child: child,
            //         );
            //       },
            //       child: Drinks(
            //         image: CoffeeDrinks.drinks[index].image,
            //         name: CoffeeDrinks.drinks[index].name,
            //         description: CoffeeDrinks.drinks[index].description,
            //       ),
            //     ),
            //   ),
            // ),
            Expanded(
              child: ListView.builder(
                controller: controller,
                itemCount: CoffeeDrinks.drinks.length,
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    animation: controller,
                    builder: (context, child) {
                      double offset = 0;

                      if (controller.hasClients) {
                        // position of this item relative to scroll
                        offset =
                            controller.offset -
                            (index * 140); // 120 = item height
                      }

                      // normalize offset into [0..1]
                      double scale = (1 - (offset.abs() / 300)).clamp(0.8, 1.0);

                      return Transform.scale(
                        scale: scale,
                        alignment: Alignment.topCenter,
                        child: child,
                      );
                    },
                    child: Drinks(
                      image: CoffeeDrinks.drinks[index].image,
                      name: CoffeeDrinks.drinks[index].name,
                      description: CoffeeDrinks.drinks[index].description,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
