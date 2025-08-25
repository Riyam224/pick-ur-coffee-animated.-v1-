import 'package:flutter/material.dart';

class DrinkQuantity extends StatefulWidget {
  const DrinkQuantity({super.key});

  @override
  State<DrinkQuantity> createState() => _DrinkQuantityState();
}

class _DrinkQuantityState extends State<DrinkQuantity> {
  // todo i dont want it to called outside this widget
  int numberOfCups = 1;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 200,
        height: 100,

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              children: [
                Icon(Icons.local_cafe_outlined),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (numberOfCups > 1) {
                        numberOfCups--;
                      }
                    });
                  },
                  icon: Icon(Icons.remove),
                ),
              ],
            ),
            Text(
              numberOfCups.toString(),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      numberOfCups++;
                    });
                  },
                  icon: Icon(Icons.add),
                ),
                Icon(Icons.local_cafe_outlined),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
