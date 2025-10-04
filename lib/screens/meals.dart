import 'package:flutter/material.dart';
import 'package:recipe_app/models/meal.dart';
import 'package:recipe_app/screens/meal_details_screen.dart';
import 'package:recipe_app/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key, this.title,
   required this.meal, 
   //required this.onFavouriteMealsStatus
   });
  
  final String? title; //? means not must but optional 
  final List<Meal> meal;
  //final void Function(Meal meal) onFavouriteMealsStatus;

      void selectMeal(BuildContext context, Meal meal){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> MealDetailsScreen(meal: meal,
       // onFavouriteMealsStatus: onFavouriteMealsStatus,
        ),
        ),
        );
      }

  @override
  Widget build(BuildContext context) {

     Widget content = Center(child: Column(mainAxisSize: MainAxisSize.min,
          children: [
            Text('Uh oh..... Nothing here!',style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              color: Theme.of(context).colorScheme.onBackground,),
              ),
            SizedBox(height: 18),
            Text('Try selecting a different category',style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.onBackground,
            ),)
          ],
        ),);
        if(meal.isNotEmpty){
          content = ListView.builder(
            itemCount: meal.length,
            itemBuilder: (context, index) =>MealItem(meal: meal[index], onSelectMeal: (meal){
              selectMeal(context, meal);
            },)
            );
        }

        if(title == null){
          return content;
        }
    
    return Scaffold(appBar: AppBar(title: Text(title!),
     ),
     body: content,
     );
  }
}