import 'package:flutter/material.dart';
import 'package:food_app/meal.dart';
import 'package:food_app/ApiService.dart';
import 'package:food_app/screens/home_screen.dart';
import 'package:food_app/screens/recipe_details_screen.dart';
import 'package:food_app/screens/favorites_screen.dart';
import 'package:food_app/widgets/phone_frame.dart';
import 'package:food_app/widgets/showcase_sidebar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Healthy Recipes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B35),
          primary: const Color(0xFFFF6B35),
          background: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
      ),
      home: const MainResponsiveLayout(),
    );
  }
}

class MainResponsiveLayout extends StatefulWidget {
  const MainResponsiveLayout({super.key});

  @override
  State<MainResponsiveLayout> createState() => _MainResponsiveLayoutState();
}

class _MainResponsiveLayoutState extends State<MainResponsiveLayout> {
  List<Meal> _allMeals = [];
  final List<Meal> _favorites = [];
  bool _isLoading = true;
  String _searchQuery = '';
  String _selectedCategory = 'Chicken'; // Chicken selected by default as in mockup
  Meal? _selectedRecipe;
  int _mobileSelectedIndex = 0;

  final List<String> _categories = ['Chicken', 'Fish', 'Salad', 'Breakfast', 'Soup'];

  @override
  void initState() {
    super.initState();
    _fetchMeals();
  }

  Future<void> _fetchMeals() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final meals = await Apiservice.getAllMeals();
      setState(() {
        _allMeals = meals;
        _isLoading = false;
        if (meals.isNotEmpty) {
          _selectedRecipe = meals.first;
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _toggleFavorite(Meal meal) {
    setState(() {
      final index = _favorites.indexWhere((element) => element.id == meal.id);
      if (index >= 0) {
        _favorites.removeAt(index);
      } else {
        _favorites.add(meal);
      }
    });
  }

  bool _isFavorite(Meal meal) {
    return _favorites.any((element) => element.id == meal.id);
  }

  List<Meal> get _filteredMeals {
    return _allMeals.where((meal) {
      final matchesCategory = meal.category.toLowerCase() == _selectedCategory.toLowerCase();
      final matchesSearch = meal.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          meal.description.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 1150;

    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0xFFFF6B35),
          ),
        ),
      );
    }

    if (isDesktop) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left branding & showcase sidebar
              const ShowcaseSidebar(),
              
              // Device 1: Home Screen
              PhoneFrame(
                title: "Home Screen",
                child: HomeScreenContent(
                  allMeals: _allMeals,
                  filteredMeals: _filteredMeals,
                  categories: _categories,
                  selectedCategory: _selectedCategory,
                  searchQuery: _searchQuery,
                  onCategorySelected: (cat) {
                    setState(() {
                      _selectedCategory = cat;
                    });
                  },
                  onSearchChanged: (query) {
                    setState(() {
                      _searchQuery = query;
                    });
                  },
                  onRecipeSelected: (meal) {
                    setState(() {
                      _selectedRecipe = meal;
                    });
                  },
                  onToggleFavorite: _toggleFavorite,
                  isFavorite: _isFavorite,
                  bottomNavIndex: 0,
                  onBottomNavChanged: (index) {
                    // Decorative in desktop side-by-side mode
                  },
                ),
              ),

              // Device 2: Recipe Details Screen
              PhoneFrame(
                title: "Recipe Details Screen",
                child: _selectedRecipe == null
                    ? const Center(child: Text("Select a recipe to view details"))
                    : RecipeDetailsScreenContent(
                        meal: _selectedRecipe!,
                        isFavorite: _isFavorite(_selectedRecipe!),
                        onToggleFavorite: () {
                          _toggleFavorite(_selectedRecipe!);
                        },
                        onBack: () {
                          // No-op in desktop side-by-side mode
                        },
                        showBackButton: false,
                      ),
              ),

              // Device 3: Favorites Screen
              PhoneFrame(
                title: "Favorites Screen",
                child: FavoritesScreenContent(
                  favorites: _favorites,
                  onRemove: _toggleFavorite,
                  onRecipeSelected: (meal) {
                    setState(() {
                      _selectedRecipe = meal;
                    });
                  },
                  bottomNavIndex: 1,
                  onBottomNavChanged: (index) {
                    // Decorative in desktop side-by-side mode
                  },
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      // Mobile Single Frame view
      return Scaffold(
        body: _mobileSelectedIndex == 0
            ? HomeScreenContent(
                allMeals: _allMeals,
                filteredMeals: _filteredMeals,
                categories: _categories,
                selectedCategory: _selectedCategory,
                searchQuery: _searchQuery,
                onCategorySelected: (cat) {
                  setState(() {
                    _selectedCategory = cat;
                  });
                },
                onSearchChanged: (query) {
                  setState(() {
                    _searchQuery = query;
                  });
                },
                onRecipeSelected: (meal) {
                  setState(() {
                    _selectedRecipe = meal;
                  });
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Scaffold(
                        body: RecipeDetailsScreenContent(
                          meal: meal,
                          isFavorite: _isFavorite(meal),
                          onToggleFavorite: () {
                            _toggleFavorite(meal);
                          },
                          onBack: () {
                            Navigator.pop(context);
                          },
                          showBackButton: true,
                        ),
                      ),
                    ),
                  );
                },
                onToggleFavorite: _toggleFavorite,
                isFavorite: _isFavorite,
                bottomNavIndex: _mobileSelectedIndex,
                onBottomNavChanged: (index) {
                  setState(() {
                    _mobileSelectedIndex = index;
                  });
                },
              )
            : FavoritesScreenContent(
                favorites: _favorites,
                onRemove: _toggleFavorite,
                onRecipeSelected: (meal) {
                  setState(() {
                    _selectedRecipe = meal;
                  });
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Scaffold(
                        body: RecipeDetailsScreenContent(
                          meal: meal,
                          isFavorite: _isFavorite(meal),
                          onToggleFavorite: () {
                            _toggleFavorite(meal);
                          },
                          onBack: () {
                            Navigator.pop(context);
                          },
                          showBackButton: true,
                        ),
                      ),
                    ),
                  );
                },
                bottomNavIndex: _mobileSelectedIndex,
                onBottomNavChanged: (index) {
                  setState(() {
                    _mobileSelectedIndex = index;
                  });
                },
              ),
      );
    }
  }
}
