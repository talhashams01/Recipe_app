//import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:recipe_app/data/dummy_data.dart';
import 'package:recipe_app/screens/meals.dart';
import 'package:recipe_app/models/category.dart';
import 'package:recipe_app/widgets/category_grid_item.dart';
import 'package:recipe_app/models/meal.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen(
      {super.key,
      // required this.onFavouriteMealsStatus,
      required this.availableMeals});
  // final void Function(Meal meal) onFavouriteMealsStatus;
  final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
      lowerBound: 0,
      upperBound: 1,
    );
    // _animationController.stop(); //for stop animation
    _animationController.forward(); // for starting animation
    // _animationController.repeat();    //for repeating
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _animationController.dispose();
  }

  void _selectCategory(BuildContext context, Category category) {
    final filteredMeals = widget.availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => MealsScreen(
                  title: category.title,
                  meal: filteredMeals,
                  // onFavouriteMealsStatus: onFavouriteMealsStatus,
                )));
  }

  @override
  Widget build(BuildContext context) {
    return // Scaffold(appBar: AppBar(title: Text('pick your category'),),
        //body:
        AnimatedBuilder(
      animation: _animationController,
      child: GridView(
        padding: EdgeInsets.all(24),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
        ),
        children: [
          for (final category in availableCategories)
            CategoryGridItem(
              category: category,
              onSelectCategory: () {
                _selectCategory(context, category);
              },
            )
        ],
      ),
      //  builder: (context, child)=> Padding(
      //   padding: EdgeInsets.only(top: 100 - _animationController.value * 100),
      //   child: child),
      builder: (context, child) => SlideTransition(
        position:
            //_animationController.drive(
            Tween(
          begin: const Offset(0, 0.3),
          end: const Offset(0, 0),
        ).animate(CurvedAnimation(
                parent: _animationController, curve: Curves.easeInOut)),
        // ),
        child: child,
      ),
    );
  }
}
