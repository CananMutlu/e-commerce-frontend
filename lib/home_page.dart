import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';
import 'profile_page.dart';
import 'category_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> categories = const [
    {"icon": Icons.checkroom, "label": "Giyim"},
    {"icon": Icons.phone_android, "label": "Elektronik"},
    {"icon": Icons.home, "label": "Ev & Yaşam"},
    {"icon": Icons.videogame_asset, "label": "Oyun"},
    {"icon": Icons.watch, "label": "Aksesuar"},
  ];

  final List<Map<String, dynamic>> featuredProducts = const [
    {
      "name": "Kablosuz Kulaklık",
      "category": "Elektronik",
      "price": 299,
      "rating": 4.8,
      "image": "assets/images/KablosuzKulaklık.jpeg"
    },
    {
      "name": "Erkek T-Shirt",
      "category": "Giyim",
      "price": 89,
      "rating": 4.5,
      "image": "assets/images/tisort.jpg"
    },
    {
      "name": "Elbise",
      "category": "Giyim",
      "price": 129,
      "rating": 4.2,
      "image": "assets/images/KırmızıElbise.jpg"
    },
    {
      "name": "Portafilter",
      "category": "Ev & Yaşam",
      "price": 850,
      "rating": 4.7,
      "image": "assets/images/Portafilter.jpeg"
    },
  ];

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ShopApp"),
        actions: [
          IconButton(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        children: [
          _buildSearchBar(),
          _buildBanner(),
          _buildCategoryList(context),
          _buildFeaturedProducts(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfilePage()),
          );
        },
        child: const Icon(Icons.person),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Ürün ara...",
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Colors.blue, Colors.purple]),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Yeni Sezon",
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("%50'ye varan indirimler",
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
              child: const Text("İncele", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryList(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Kategoriler", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Tümü"),
            ],
          ),
        ),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryPage(category: cat["label"]),
                    ),
                  );
                },
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.grey[200],
                      child: Icon(cat["icon"], color: Colors.black),
                    ),
                    const SizedBox(height: 4),
                    Text(cat["label"]),
                  ],
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(width: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedProducts() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Öne Çıkan Ürünler", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Tümü"),
            ],
          ),
        ),
        SizedBox(
          height: 250,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: featuredProducts.length,
            itemBuilder: (context, index) {
              final product = featuredProducts[index];
              return SizedBox(
                width: 160,
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.asset(product["image"],
                            height: 100, width: double.infinity, fit: BoxFit.cover),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(product["name"], style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(product["category"], style: const TextStyle(color: Colors.grey)),
                            Text("₺${product["price"]}", style: const TextStyle(color: Colors.blue)),
                            RatingBarIndicator(
                              rating: product["rating"],
                              itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
                              itemSize: 16,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(width: 16),
          ),
        ),
      ],
    );
  }
}
