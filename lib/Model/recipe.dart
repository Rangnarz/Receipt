import 'package:moblieapp/Model/ingredient.dart';

class Recipe {
  String imgLabel;
  String imageUrl;
  String description;
  List<Ingredient> ingredients = [];

  Recipe(this.imageUrl, this.imgLabel, this.description, this.ingredients);

  static List<Recipe> samples = 
      [
        Recipe('assets/images/GreenThaiFishCurry.webp','Thai Green Fish Curry',
            'A spicy and flavorful Thai green fish curry made with fresh herbs, coconut milk, and tender fish fillets.',
            [
              Ingredient(name: 'Fish', quantity: 500, unit: 'grams'),
              Ingredient(name: 'Coconut Milk', quantity: 1, unit: 'tablespoon'),
              Ingredient(name: 'Green Curry Paste', quantity: 2, unit: 'tablespoon'),
              Ingredient(name: 'Bamboo Shoots', quantity:100, unit: 'grams'),
              Ingredient(name: 'Thai Basil', quantity: 1, unit: 'handful'),
              Ingredient(name: 'Fish Sauce', quantity: 2, unit: 'tablespoon')]),
        Recipe('assets/images/northernlarb.webp','Northern Larb',
            'A traditional Northern Thai salad made with minced meat, herbs, and a tangy dressing.',
            [
              Ingredient(name: 'Minced Meat', quantity: 200, unit: 'grams'),
              Ingredient(name: 'Lemongrass', quantity: 1, unit: 'stalk'),
              Ingredient(name: 'Thai Basil', quantity: 1, unit: 'tablespoon')]),
        Recipe('assets/images/PadThai.webp','Pad Thai',
            'A popular stir-fried noodle dish with tamarind, fish sauce, and a variety of toppings.',
            [
              Ingredient(name: 'Noodles', quantity: 200, unit: 'grams'),
              Ingredient(name: 'Tamarind Paste', quantity: 1, unit: 'tablespoon'),
              Ingredient(name: 'Fish Sauce', quantity: 2, unit: 'tablespoon')]),
        Recipe('assets/images/ThaiFishcakes.webp','Thai Fishcakes',
            'Crispy fish cakes made with fresh fish, herbs, and spices, often served with a sweet chili sauce.',[
              Ingredient(name: 'Fish', quantity: 300, unit: 'grams'),
              Ingredient(name: 'Red Curry Paste', quantity: 1, unit: 'tablespoon'),
              Ingredient(name: 'Green Beans', quantity: 50, unit: 'grams')]),
        Recipe('assets/images/tigersalad.webp','Tiger Salad',
            'A refreshing salad made with shredded vegetables and a tangy dressing.',
            [
              Ingredient(name: 'Shredded Vegetables', quantity: 200, unit: 'grams'),
              Ingredient(name: 'Lime Juice', quantity: 1, unit: 'tablespoon'),
              Ingredient(name: 'Chili Flakes', quantity: 1, unit: 'teaspoon')]),      ];
}