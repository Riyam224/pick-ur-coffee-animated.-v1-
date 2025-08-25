import 'package:flutter/material.dart';
import 'package:pick_ur_coffee/core/models/coffee_drinks_models.dart';
import 'package:pick_ur_coffee/features/details/views/widgets/drink_quantity.dart';
import 'package:pick_ur_coffee/features/details/views/widgets/toggle_widget.dart';

class DetailsView extends StatefulWidget {
  const DetailsView({super.key});

  @override
  State<DetailsView> createState() => _DetailsViewState();
}

class _DetailsViewState extends State<DetailsView> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  double _currentPage = 0;
  int selectedIndex = 0;
  int? selectedSize;
  bool isSelectedSize = false;
  double drinkSize = 1.1;

  final List<IconData> icons = [
    Icons.no_drinks_outlined,
    Icons.local_cafe_outlined,
    Icons.coffee_maker_outlined,
    Icons.icecream_outlined,
  ];

  @override
  void initState() {
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 1;
      });
    });
    super.initState();
  }

  // todo  implement drinks list
  final drinks = CoffeeDrinks.drinks;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[50],
      body: Stack(
        children: [
          /// todo  Header with name + price
          Positioned(
            top: 80,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      drinks[_currentPage.round()].name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(drinks[_currentPage.round()].description),
                  ],
                ),
                Text(
                  "£${drinks[_currentPage.round()].price}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// todo  PageView with drinks + shadows
          PageView.builder(
            itemCount: drinks.length,
            controller: _pageController,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final scale = drinkSize - (_currentPage - index).abs() * 1.0;
              final translateX = (_currentPage - index).abs() * 400;

              return Transform.translate(
                offset: Offset(translateX, 0),
                child: Transform.scale(
                  scale: scale.clamp(0.5, 1.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      cupWithShadow(drinks[index].image),
                      const SizedBox(height: 200),
                    ],
                  ),
                ),
              );
            },
          ),

          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ...List.generate(4, (index) {
                        return IconButton(
                          icon: Icon(icons[index]),
                          iconSize: 45,
                          color: selectedIndex == index
                              ? Colors.brown
                              : Colors.grey,
                          onPressed: () {
                            // todo  implement icon button functionality
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      }),
                    ],
                  ),

                  SizedBox(height: 20),
                  DrinkToggle(),
                  SizedBox(height: 20),
                  DrinkQuantity(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  //todo  helper widget for cup + shadow
  Widget cupWithShadow(String cupAsset) {
    const double cupH = 220;
    const double shadowH = 28;

    return SizedBox(
      width: 200,
      height: cupH + shadowH,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(cupAsset, height: cupH, fit: BoxFit.contain),
          ),
          Positioned(
            left: 30,
            right: 30,
            bottom: 0,
            child: Image.asset(
              'assets/coffee/drinks/Ellipse 2.png', // your oval shadow image
              height: shadowH,
              fit: BoxFit.contain,
              color: Colors.black.withOpacity(0.2), // soften shadow
            ),
          ),
        ],
      ),
    );
  }
}
