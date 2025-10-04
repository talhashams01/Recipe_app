import 'package:flutter/material.dart';
import 'package:recipe_app/models/meal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_app/providers/favourites_provider.dart';

class MealDetailsScreen extends ConsumerWidget {
  const MealDetailsScreen({
   super.key,
   required this.meal,
    //required this.onFavouriteMealsStatus
    });

  final Meal meal;
  //final void Function(Meal meal) onFavouriteMealsStatus; 
  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final favouriteMeals = ref.watch(favouriteMealsProvider);

    final isFavourite = favouriteMeals.contains(meal);

    return Scaffold(appBar: AppBar(title: Text(meal.title),
    actions: [IconButton(onPressed: (){
      //onFavouriteMealsStatus(meal);
      final wasAdded = ref.read(favouriteMealsProvider.notifier)
       .toggleMealFavouriteStatus(meal);
        ScaffoldMessenger.of(context).clearSnackBars();
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(wasAdded ? 'Meal Added as a favourite' : 'Meal is removed'),
     ));
       },
        icon:AnimatedSwitcher(
        duration: Duration(microseconds: 300),
        transitionBuilder: (child, animation){
          return  RotationTransition(
           // turns: animation,
           turns: Tween<double>(
             begin: 0.5,
             end: 1.0 ,).animate(animation),
             child: child,);
        },
        child: 
         Icon(isFavourite ? Icons.star : Icons.star_border,color: Colors.yellow,
         key: ValueKey(isFavourite),
          ),),
       )],
    ),
    body: SingleChildScrollView(
      child: Column(
        children: [
          Hero(
            tag: meal.id,
            child: Image.network(meal.imageUrl,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 15),
          Text('Ingredients',style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold
          ),
          ),
          SizedBox(height: 14),
          for(final ingredients in meal.ingredients)
          Text(ingredients,style: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: Theme.of(context).colorScheme.onBackground,)),
           SizedBox(height: 24),
             Text('Steps',style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold
          ),
          ),
          SizedBox(height: 14,),
          for(final steps in meal.steps)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
            child: Text(steps,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground,
              )),
          ),
        ],
      ),
    ),
    );
  }
}