class Meal {
  final String id;
  final String name;
  final String category;
  final String description;
  final List<String> ingredients;
  final int calories;
  final String time;
  final double rating;
  final String image;

  Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.calories,
    required this.time,
    required this.rating,
    required this.image,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      description: json['description'],
      ingredients: List<String>.from(json['ingredients']),
      calories: json['calories'],
      time: json['time'],
      rating: json['rating'],
      image: json['image'],
    );
  }
}