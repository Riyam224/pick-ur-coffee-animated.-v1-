import 'package:pick_ur_coffee/core/utils/assets.gen.dart';

class CoffeeDrinks {
  final String name;
  final String description;
  final String image;
  final double price;

  CoffeeDrinks({
    required this.name,
    required this.description,
    required this.image,
    required this.price,
  });

  static List<CoffeeDrinks> drinks = [
    CoffeeDrinks(
      name: 'Chocolate',
      description: 'Creamy hot chocolate',
      image: Assets.coffee.drinks.chocolate.path,
      price: 4.50,
    ),
    CoffeeDrinks(
      name: 'Carmel Macchiato',
      description: 'Espresso with milk',
      image: Assets.coffee.drinks.carmel.path,
      price: 4.00,
    ),
    CoffeeDrinks(
      name: 'Banana Smoothie',
      description: 'A refreshing smoothie',
      image: Assets.coffee.drinks.banana.path,
      price: 3.00,
    ),
    CoffeeDrinks(
      name: 'Mocha',
      description: 'Espresso with chocolate',
      image: Assets.coffee.drinks.brownieIsland.path,
      price: 5.00,
    ),
    CoffeeDrinks(
      name: 'Strawberry Smoothie',
      description: 'A refreshing Strawberry',
      image: Assets.coffee.drinks.strawberry.path,
      price: 3.50,
    ),

    CoffeeDrinks(
      name: 'Peanut Butter Mocha',
      description: 'Espresso with chocolate',
      image: Assets.coffee.drinks.peanutButter.path,
      price: 4.50,
    ),
  ];
}
