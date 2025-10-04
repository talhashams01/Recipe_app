import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_app/models/meal.dart';

class FavouriteMealsNotifier extends StateNotifier<List<Meal>> {
      FavouriteMealsNotifier() : super([]);

      bool toggleMealFavouriteStatus(Meal meal){
       final mealIsFavourite = state.contains(meal);
        if(mealIsFavourite){
          state = state.where((m)=>m.id != meal.id).toList();
          return false;
        }
        else{
          state = [...state, meal];
          return true;
        }
       
      }
}
final favouriteMealsProvider = StateNotifierProvider<FavouriteMealsNotifier,List<Meal>>((ref) {
  return FavouriteMealsNotifier();
}); // in using provider we have 2 choices 1 is provider which is for basic 
//circumstances means to return a static list of data that never changes and 2 is StateNotifierProvider which is
// used when the data is changing in certain circumstances