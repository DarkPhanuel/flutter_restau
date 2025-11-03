import 'package:flutter/material.dart';
import 'package:restaurant/widgets/dash_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu Restaurant Esgeats',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const RestaurantMenuPage(),
    );
  }
}



// Page principale du menu
class RestaurantMenuPage extends StatefulWidget {
  const RestaurantMenuPage({super.key});

  @override
  State<RestaurantMenuPage> createState() => _RestaurantMenuPageState();
}

class _RestaurantMenuPageState extends State<RestaurantMenuPage> {
  String selectedCategory = 'Formules';

  final List<String> categories = [
    'Formules',
    'Entrées',
    'Plats',
    'Desserts',
    'Boissons',
  ];

  final Map<String, List<Dish>> menuData = {
    'Formules': [
      const Dish(
        name: 'Formule Midi',
        description: 'Entrée + Plat + Dessert du jour',
        price: 15.90,
        imagePath: 'assets/images/formule.jpg',
      ),
      const Dish(
        name: 'Formule Express',
        description: 'Plat + Boisson au choix',
        price: 12.50,
        imagePath: 'assets/images/formule.jpg',
      ),
      const Dish(
        name: 'Formule Gourmande',
        description: 'Entrée + Plat + Dessert + Café',
        price: 19.90,
        imagePath: 'assets/images/formule.jpg',
      ),
    ],
    'Entrées': [
      const Dish(
        name: 'Salade César',
        description: 'Laitue, poulet grillé, parmesan, croûtons et sauce César',
        price: 8.50,
        imagePath: 'assets/images/salade.jpg',
      ),
      const Dish(
        name: 'Soupe du Jour',
        description: 'Soupe maison préparée avec des légumes frais',
        price: 6.00,
        imagePath: 'assets/images/soupe.jpg',
      ),
      const Dish(
        name: 'Bruschetta',
        description: 'Pain grillé, tomates fraîches, basilic et huile d\'olive',
        price: 7.50,
        imagePath: 'assets/images/bruschetta.jpg',
      ),
      const Dish(
        name: 'Carpaccio de Bœuf',
        description: 'Fines tranches de bœuf, roquette, parmesan et citron',
        price: 10.00,
        imagePath: 'assets/images/carpaccio.jpg',
      ),
    ],
    'Plats': [
      const Dish(
        name: 'Burger Maison',
        description: 'Steak de bœuf, fromage, salade, tomate et frites',
        price: 14.50,
        imagePath: 'assets/images/burger.jpg',
      ),
      const Dish(
        name: 'Pasta Carbonara',
        description: 'Pâtes fraîches, lardons, crème, parmesan et jaune d\'œuf',
        price: 13.00,
        imagePath: 'assets/images/pasta.jpg',
      ),
      const Dish(
        name: 'Poulet Rôti',
        description: 'Poulet fermier rôti avec légumes de saison',
        price: 16.00,
        imagePath: 'assets/images/poulet.jpg',
      ),
      const Dish(
        name: 'Saumon Grillé',
        description: 'Pavé de saumon grillé, riz basmati et légumes vapeur',
        price: 18.50,
        imagePath: 'assets/images/saumon.jpg',
      ),
      const Dish(
        name: 'Pizza Margherita',
        description: 'Tomate, mozzarella, basilic frais',
        price: 11.00,
        imagePath: 'assets/images/pizza.jpg',
      ),
    ],
    'Desserts': [
      const Dish(
        name: 'Tiramisu',
        description: 'Dessert italien au café et mascarpone',
        price: 6.50,
        imagePath: 'assets/images/tiramisu.jpg',
      ),
      const Dish(
        name: 'Crème Brûlée',
        description: 'Crème vanillée avec sa croûte caramélisée',
        price: 6.00,
        imagePath: 'assets/images/creme_brulee.jpg',
      ),
      const Dish(
        name: 'Tarte Tatin',
        description: 'Tarte aux pommes caramélisées servie tiède',
        price: 7.00,
        imagePath: 'assets/images/tarte.jpg',
      ),
      const Dish(
        name: 'Mousse au Chocolat',
        description: 'Mousse légère au chocolat noir 70%',
        price: 5.50,
        imagePath: 'assets/images/mousse.jpg',
      ),
    ],
    'Boissons': [
      const Dish(
        name: 'Coca Cola',
        description: 'Soda rafraîchissant 33cl',
        price: 3.00,
        imagePath: 'assets/images/coca.jpg',
      ),
      const Dish(
        name: 'Jus d\'Orange Frais',
        description: 'Jus d\'orange pressé maison',
        price: 4.50,
        imagePath: 'assets/images/jus_orange.jpg',
      ),
      const Dish(
        name: 'Café Espresso',
        description: 'Café italien corsé',
        price: 2.50,
        imagePath: 'assets/images/cafe.jpg',
      ),
      const Dish(
        name: 'Thé Glacé',
        description: 'Thé glacé maison parfumé au citron',
        price: 3.50,
        imagePath: 'assets/images/the_glace.jpg',
      ),
      const Dish(
        name: 'Eau Minérale',
        description: 'Eau minérale plate ou gazeuse 50cl',
        price: 2.00,
        imagePath: 'assets/images/eau.jpg',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    // Récupération des plats de la catégorie sélectionnée
    final List<Dish> currentDishes = menuData[selectedCategory] ?? [];

    return Scaffold(
      // AppBar avec le titre du restaurant
      appBar: AppBar(
        title: const Text(
          'Menu du Restaurant Esgeats',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Column(
        children: [
          // Zone de sélection des catégories (scroll horizontal)
          _buildCategorySelector(),

          // Liste des plats (scroll vertical)
          Expanded(
            child: _buildDishList(currentDishes),
          ),
        ],
      ),
    );
  }

  // Widget pour la barre de sélection des catégories (scroll horizontal)
  Widget _buildCategorySelector() {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // Scroll horizontal
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(
                category,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 16,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                // Mise à jour de la catégorie sélectionnée
                setState(() {
                  selectedCategory = category;
                });
              },
              selectedColor: Theme.of(context).colorScheme.primaryContainer,
              backgroundColor: Colors.grey[200],
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          );
        },
      ),
    );
  }

  // Widget pour la liste des plats (scroll vertical)
  Widget _buildDishList(List<Dish> dishes) {
    if (dishes.isEmpty) {
      // Affichage si aucun plat n'est disponible
      return const Center(
        child: Text(
          'Aucun plat disponible',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: dishes.length,
      itemBuilder: (context, index) {
        final dish = dishes[index];
        // Utilisation du widget DishCard réutilisable
        return DishCard(dish: dish);
      },
    );
  }
}

