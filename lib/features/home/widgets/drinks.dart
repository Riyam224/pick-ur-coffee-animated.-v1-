import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pick_ur_coffee/core/utils/assets.gen.dart';

class Drinks extends StatelessWidget {
  const Drinks({
    super.key,
    required this.image,
    required this.name,
    required this.description,
  });

  final String image;
  final String name;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Card(
            color: Colors.brown[50],
            elevation: 4,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 76),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [],
              ),
            ),
          ),
        ),

        Positioned(
          top: -16,
          left: 20,
          child: Center(child: Image.asset(image, height: 160)),
        ),

        Positioned(
          top: 110,
          left: 6,
          child: Center(
            child: Image.asset(
              Assets.coffee.drinks.shadow.path,
              opacity: const AlwaysStoppedAnimation(0.7),
              height: 88,
              // color: Colors.black45,
              width: 110,
              // width: 110,
            ),
          ),
        ),
        Positioned(
          top: 66,
          right: 50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown[800],
                ),
              ),
              Text(
                description,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
            ],
          ),
        ),
        Positioned(
          right: 5,
          top: 130,
          child: GestureDetector(
            onTap: () {
              GoRouter.of(context).go('/details');
            },
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.brown[200],
              ),
              child: Center(
                child: Icon(
                  Icons.local_drink_outlined,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
