
import 'package:flutter/material.dart';

void main() {
  runApp(const KedaiKuApp());
}

class FoodItem {
  final String name;
  final String category;
  final String price;
  final String image;
  final String description;

  const FoodItem({
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.description,
  });
}

class KedaiKuApp extends StatelessWidget {
  const KedaiKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KedaiKu',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFF7622),
        scaffoldBackgroundColor: const Color(0xFFFFFBF5),
        fontFamily: 'Roboto',
      ),
      home: const Scaffold(
        body: Center(
          child: Text(
            'KedaiKu Berhasil Tampil',
            style: TextStyle(
              fontSize: 22,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController =
  TextEditingController();

  String selectedCategory = 'Semua';
  String searchQuery = '';

  final Set<String> favorites = {};
  int cartCount = 0;

  final List<String> categories = [
    'Semua',
    'Makanan',
    'Minuman',
    'Cemilan',
  ];

  final List<FoodItem> foods = [
    FoodItem(
      name: 'Nasi Goreng Spesial',
      category: 'Makanan',
      price: 'Rp18.000',
      image:
      'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=500',
      description: 'Nasi goreng dengan telur dan sayuran',
    ),
    FoodItem(
      name: 'Burger Beef',
      category: 'Makanan',
      price: 'Rp22.000',
      image:
      'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500',
      description: 'Burger daging sapi pilihan',
    ),
    FoodItem(
      name: 'Es Kopi Susu',
      category: 'Minuman',
      price: 'Rp15.000',
      image:
      'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=500',
      description: 'Kopi susu gula aren',
    ),
    FoodItem(
      name: 'Jus Jeruk',
      category: 'Minuman',
      price: 'Rp12.000',
      image:
      'https://images.unsplash.com/photo-1613478223719-2ab802602423?w=500',
      description: 'Jus jeruk segar',
    ),
    FoodItem(
      name: 'Kentang Goreng',
      category: 'Cemilan',
      price: 'Rp14.000',
      image:
      'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=500',
      description: 'Kentang goreng renyah',
    ),
    FoodItem(
      name: 'Pizza',
      category: 'Makanan',
      price: 'Rp28.000',
      image:
      'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=500',
      description: 'Pizza dengan topping keju',
    ),
  ];

  List<FoodItem> get filteredFoods {
    return foods.where((food) {
      final matchCategory = selectedCategory == 'Semua' ||
          food.category == selectedCategory;

      final matchSearch = food.name
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

      return matchCategory && matchSearch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF7622),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'KedaiKu',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Pesan makanan favoritmu',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Stack(
                    children: [
                      IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Jumlah pesanan: $cartCount produk',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.shopping_cart_outlined,
                          size: 28,
                        ),
                      ),
                      if (cartCount > 0)
                        Positioned(
                          right: 5,
                          top: 3,
                          child: CircleAvatar(
                            radius: 9,
                            backgroundColor: Colors.red,
                            child: Text(
                              '$cartCount',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // BANNER PROMO
              Container(
                height: 165,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF7622),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -15,
                      top: -25,
                      child: Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'PROMO SPESIAL!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Nikmati Menu Favoritmu',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'Lezat, hemat, dan berkualitas.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Lihat Menu',
                              style: TextStyle(
                                color: Color(0xFFFF7622),
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // SEARCH
              TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Cari makanan atau minuman...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // CATEGORY
              const Text(
                'Kategori Menu',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                height: 43,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) =>
                  const SizedBox(width: 9),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final selected =
                        selectedCategory == category;

                    return ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      selectedColor: const Color(0xFFFF7622),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selected
                            ? Colors.white
                            : Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 22),

              // PRODUCT TITLE
              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Menu Favorit',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${filteredFoods.length} menu',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // PRODUCT GRID
              if (filteredFoods.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(30),
                  child: Center(
                    child: Text('Menu tidak ditemukan'),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredFoods.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.70,
                  ),
                  itemBuilder: (context, index) {
                    final food = filteredFoods[index];
                    final isFavorite =
                    favorites.contains(food.name);

                    return Card(
                      elevation: 2,
                      color: Colors.white,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.network(
                                  food.image,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.orange.shade50,
                                      child: const Icon(
                                        Icons.fastfood,
                                        size: 55,
                                        color: Colors.orange,
                                      ),
                                    );
                                  },
                                ),
                                Positioned(
                                  right: 7,
                                  top: 7,
                                  child: CircleAvatar(
                                    radius: 17,
                                    backgroundColor: Colors.white,
                                    child: IconButton(
                                      padding: EdgeInsets.zero,
                                      iconSize: 19,
                                      onPressed: () {
                                        setState(() {
                                          if (isFavorite) {
                                            favorites.remove(food.name);
                                          } else {
                                            favorites.add(food.name);
                                          }
                                        });
                                      },
                                      icon: Icon(
                                        isFavorite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  food.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  food.description,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 10,
                                  ),
                                ),
                                const SizedBox(height: 9),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        food.price,
                                        style: const TextStyle(
                                          color: Color(0xFFFF7622),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      borderRadius:
                                      BorderRadius.circular(10),
                                      onTap: () {
                                        setState(() {
                                          cartCount++;
                                        });
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              '${food.name} ditambahkan ke keranjang',
                                            ),
                                            duration: const Duration(
                                              seconds: 1,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(7),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFF7622),
                                          borderRadius:
                                          BorderRadius.circular(9),
                                        ),
                                        child: const Icon(
                                          Icons.add,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'KedaiKu - Lezat Setiap Saat',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
