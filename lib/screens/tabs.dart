import 'package:flutter/material.dart';
import'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipe_app/screens/categories.dart';

//import 'package:flutter_udemy_sec8/data/dummy_data.dart';
//import 'package:recipe_app/categories.dart';
import 'package:recipe_app/screens/filters.dart';
import 'package:recipe_app/screens/meals.dart';
//import 'package:flutter_udemy_sec8/models/meal.dart';
import 'package:recipe_app/widgets/main_drawer.dart';
import 'package:recipe_app/providers/meals_provider.dart';
import 'package:recipe_app/providers/favourites_provider.dart';
import 'package:recipe_app/providers/filters_provider.dart';

const kInitialFilters = {
Filter.glutenFree:false, // initially it will be false
    Filter.lactoseFree: false,
    Filter.vegetarian: false,
    Filter.vegan: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});
  //final void Function(Meal meal) onFavouriteMealsStatus;

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
 // final List<Meal> _favouriteMeals = [];

  Map<Filter, bool>_selectedFilters = kInitialFilters;

  // void _showInfoMessage(String message){
  //   ScaffoldMessenger.of(context).clearSnackBars();
  //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message),
  //   ));
  // }
  
  //   void _favouriteMealsStatus (Meal meal){
  //     final isExisting = _favouriteMeals.contains(meal);
  //     if(isExisting == true){
  //       setState(() {
  //                 _favouriteMeals.remove(meal);
  //       });
  //       _showInfoMessage('Meal is no longer a favourite');
  //     }
  //     else{
  //       setState(() {
  //         _favouriteMeals.add(meal);
  //       });
  //       _showInfoMessage('Added as a favourite');
  //     }
  // }

    var  activeScreenTitle = 'Categories'; 

      int _selectedPageIndex = 0;

  void _selectPage(int index){
    setState(() {
      _selectedPageIndex = index;
    });
  }
    void _setScreen(String identifier) async {
         Navigator.pop(context); // for closing drawer
          if(identifier == 'filters'){
           
          final result = await Navigator.push<Map<Filter,bool>>(context,
           MaterialPageRoute(builder: (context)=>FiltersScreen(currentFilters: _selectedFilters,),
            ));
            setState(() {
                 _selectedFilters = result ?? kInitialFilters; // ?? means conditional fallback value if result is null
            });
         

          }

          //else{
            //Navigator.pop(context);// if we click meals then it closes the drawer so we simply pass pop
        // }
    }

  @override
  Widget build(BuildContext context) {
      final meals =  ref.watch(mealsProvider); //ref property used to setup listeners for our provider(ref allowed by riverpod pkg and bcz of consumerstate usage)
      final availableMeals = meals.where((meal){
          if(_selectedFilters[Filter.glutenFree]! && !meal.isGlutenFree){
            return false;
          }
           if(_selectedFilters[Filter.lactoseFree]! && !meal.isLactoseFree){
            return false;
          }
           if(_selectedFilters[Filter.vegetarian]! && !meal.isVegetarian){
            return false;
          }
           if(_selectedFilters[Filter.vegan]! && !meal.isVegan){
            return false;
          }
          return true;
      }).toList();

    Widget activeScreen = CategoriesScreen(//onFavouriteMealsStatus: _favouriteMealsStatus,
    availableMeals: availableMeals,);
    var activeScreenTitle = 'Categories';
    if(_selectedPageIndex == 1){
      final favouriteMeals = ref.watch(favouriteMealsProvider);
      activeScreen = MealsScreen(meal: favouriteMeals,// onFavouriteMealsStatus: _favouriteMealsStatus,
      );
      activeScreenTitle = 'Your Favourites';
    }
  
      return Scaffold(appBar: AppBar(title: Text(activeScreenTitle),
    ),

    drawer: MainDrawer(onSelectScreen: _setScreen,),

    body: activeScreen,
    bottomNavigationBar: BottomNavigationBar(
      onTap: _selectPage,
      currentIndex: _selectedPageIndex,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.set_meal), label:'Categories' ),
        BottomNavigationBarItem(icon: Icon(Icons.star),label: 'Favourites'),
      ],
    ) ,
    );
  }
}