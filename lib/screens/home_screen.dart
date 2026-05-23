import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'product_details_screen.dart';
import 'notification_screen.dart';
import 'categories_screen.dart';
import 'filter_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Just for you';
  int? _selectedProductIndex;

  final List<Map<String, dynamic>> _allProducts = [
    {
      'title': 'Orange',
      'price': '\$30',
      'image': 'assets/fruits/orange1-removebg-preview.png',
      'weight': '100 gm',
      'isLiked': true,
      'category': 'Fruits',
    },
    {
      'title': 'Strawberry',
      'price': '\$50',
      'image': 'assets/fruits/strawberry-removebg-preview.png',
      'weight': '100 gm',
      'isLiked': false,
      'category': 'Fruits',
    },
    {
      'title': 'Banana',
      'price': '\$20',
      'image': 'assets/fruits/banana-removebg-preview.png',
      'weight': '500 gm',
      'isLiked': false,
      'category': 'Fruits',
    },
    {
      'title': 'Blueberry',
      'price': '\$60',
      'image': 'assets/fruits/freshberry-removebg-preview.png',
      'weight': '150 gm',
      'isLiked': true,
      'category': 'Fruits',
    },
    {
      'title': 'Potato Chips',
      'price': '\$15',
      'image': 'assets/snaks/snacks_1-removebg-preview.png',
      'weight': '200 gm',
      'isLiked': true,
      'category': 'Snacks',
    },
    {
      'title': 'Mixed Nuts',
      'price': '\$25',
      'image': 'assets/snaks/download__4_-removebg-preview.png',
      'weight': '250 gm',
      'isLiked': false,
      'category': 'Snacks',
    },
    {
      'title': 'Bingo Tedhe Medhe',
      'price': '\$18',
      'image': 'assets/snaks/download__3_-removebg-preview.png',
      'weight': '150 gm',
      'isLiked': true,
      'category': 'Snacks',
    },
    {
      'title': 'Kurkure Puffcorn',
      'price': '\$10',
      'image': 'assets/snaks/puffcorn-removebg-preview.png',
      'weight': '100 gm',
      'isLiked': false,
      'category': 'Snacks',
    },
    {
      'title': 'Samosa',
      'price': '\$22',
      'image': 'assets/snaks/samosa-removebg-preview.png',
      'weight': '300 gm',
      'isLiked': true,
      'category': 'Snacks',
    },
    {
      'title': 'Smoodh Chocolate',
      'price': '\$2',
      'image': 'assets/drinks/smoodh_choclate-removebg-preview.png',
      'weight': '85 ml',
      'isLiked': false,
      'category': 'Drinks',
    },
    {
      'title': 'Smoodh Caramel',
      'price': '\$2',
      'image': 'assets/drinks/smooth_yellow-removebg-preview.png',
      'weight': '85 ml',
      'isLiked': true,
      'category': 'Drinks',
    },
    {
      'title': 'Pepsi Can',
      'price': '\$5',
      'image': 'assets/drinks/pepsi_tin-removebg-preview.png',
      'weight': '330 ml',
      'isLiked': false,
      'category': 'Drinks',
    },
    {
      'title': 'Coca Cola Can',
      'price': '\$5',
      'image': 'assets/drinks/coke_tin-removebg-preview.png',
      'weight': '330 ml',
      'isLiked': true,
      'category': 'Drinks',
    },
    {
      'title': 'Pepsi Bottle',
      'price': '\$8',
      'image': 'assets/drinks/pespsi-removebg-preview.png',
      'weight': '600 ml',
      'isLiked': false,
      'category': 'Drinks',
    },
    {
      'title': 'Coca Cola Bottle',
      'price': '\$10',
      'image': 'assets/drinks/coke-removebg-preview.png',
      'weight': '750 ml',
      'isLiked': true,
      'category': 'Drinks',
    },
    {
      'title': 'Farm Eggs',
      'price': '\$12',
      'image': 'assets/eggs/eggs-removebg-preview.png',
      'weight': '1 Dozen',
      'isLiked': true,
      'category': 'Eggs',
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    if (_selectedCategory == 'Just for you') {
      return _allProducts;
    }
    return _allProducts
        .where((p) => p['category'] == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(screenWidth * 0.06), // ~24
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=11',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Hey, Alex',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(width: 4),
                              const Text('👋', style: TextStyle(fontSize: 16)),
                            ],
                          ),
                          Text(
                            'Good Morning',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.borderGrey.withOpacity(0.5),
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(
                            Icons.notifications_none_rounded,
                            color: AppColors.textDark,
                            size: 24,
                          ),
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const NotificationScreen(),
                              ),
                            );
                          },
                        ),
                        Positioned(
                          top: 10,
                          right: 12,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Search Bar
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppColors.textGrey,
                          ),
                          filled: true,
                          fillColor: AppColors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 0,
                            horizontal: 20,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 10,
                        ),
                      ],
                      border: Border.all(
                        color: AppColors.borderGrey.withOpacity(0.3),
                      ),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.tune_rounded,
                        color: AppColors.textDark,
                      ),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const FilterScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Promotional Banner
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(
                      left: screenWidth * 0.05,
                      top: 15,
                      bottom: 15,
                      right: screenWidth * 0.35, // Responsive padding for image
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF8C22), Color(0xFFFFB570)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hurry Up! Get 20% Off',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                            fontSize: screenWidth < 350 ? 12 : 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Fresh Food Everyday\nFro FocoFresh',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w800,
                            height: 1.3,
                            fontSize: screenWidth < 350 ? 16 : 18,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.white,
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 10,
                            ),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            'Shop Now',
                            style: TextStyle(
                              fontSize: screenWidth < 350 ? 11 : 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: -screenWidth * 0.05,
                    bottom: -15,
                    top: -30,
                    child: Image.asset(
                      'assets/fruits/orange1-removebg-preview.png',
                      width: screenWidth * 0.50,
                      fit: BoxFit.contain,
                      errorBuilder:
                          (_, __, ___) => const Icon(
                            Icons.fastfood,
                            size: 60,
                            color: Colors.white,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Promo dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 6,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: AppColors.borderGrey.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: AppColors.borderGrey.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: AppColors.borderGrey.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Categories Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categories',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const CategoriesScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        color: Color(0xFFFFB570),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Categories List
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  children: [
                    _buildCategoryChip(
                      'Just for you',
                      isSelected: _selectedCategory == 'Just for you',
                      onTap:
                          () => setState(
                            () => _selectedCategory = 'Just for you',
                          ),
                    ),
                    _buildCategoryChip(
                      'Fruits',
                      isSelected: _selectedCategory == 'Fruits',
                      iconWidget: Image.asset(
                        'assets/fruits/orange1-removebg-preview.png',
                        width: 20,
                        height: 20,
                        fit: BoxFit.contain,
                      ),
                      onTap: () => setState(() => _selectedCategory = 'Fruits'),
                    ),
                    _buildCategoryChip(
                      'Snacks',
                      isSelected: _selectedCategory == 'Snacks',
                      iconWidget: const Text(
                        '🍘',
                        style: TextStyle(fontSize: 14),
                      ),
                      onTap: () => setState(() => _selectedCategory = 'Snacks'),
                    ),
                    _buildCategoryChip(
                      'Drinks',
                      isSelected: _selectedCategory == 'Drinks',
                      iconWidget: const Text(
                        '🥤',
                        style: TextStyle(fontSize: 14),
                      ),
                      onTap: () => setState(() => _selectedCategory = 'Drinks'),
                    ),
                    _buildCategoryChip(
                      'Eggs',
                      isSelected: _selectedCategory == 'Eggs',
                      iconWidget: const Text(
                        '🥚',
                        style: TextStyle(fontSize: 14),
                      ),
                      onTap: () => setState(() => _selectedCategory = 'Eggs'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Product Grid
              _filteredProducts.isEmpty
                  ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text(
                        'No products found in this category',
                        style: TextStyle(color: AppColors.textGrey),
                      ),
                    ),
                  )
                  : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    clipBehavior: Clip.none,
                    itemCount: _filteredProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          mainAxisExtent:
                              240, // Fixed height avoids all overflow issues
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 24,
                        ),
                    itemBuilder: (context, index) {
                      return _buildProductCard(context, index);
                    },
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(
    String label, {
    bool isSelected = false,
    Widget? iconWidget,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding:
            iconWidget == null
                ? const EdgeInsets.symmetric(horizontal: 20, vertical: 12)
                : const EdgeInsets.only(left: 6, right: 16, top: 6, bottom: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconWidget != null) ...[
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.scaffoldBackground,
                  shape: BoxShape.circle,
                ),
                child: iconWidget,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.white : AppColors.textDark,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, int index) {
    // Check bounds in case filtered products list is smaller
    if (index >= _filteredProducts.length) return const SizedBox.shrink();

    final product = _filteredProducts[index];
    bool isFirst = index == 0;
    bool isLiked = product['isLiked'] as bool;
    String title = product['title'] as String;
    String price = product['price'] as String;
    String weight = product['weight'] as String;
    String imagePath = product['image'] as String;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedProductIndex = index;
        });
        Navigator.of(context).push(
          MaterialPageRoute(
            builder:
                (_) => ProductDetailsScreen(
                  title: title,
                  price: price,
                  weight: weight,
                  imagePath: imagePath,
                  heroTag: 'product-$index',
                ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color:
                (_selectedProductIndex != null &&
                        _selectedProductIndex == index)
                    ? AppColors.primary.withOpacity(0.4)
                    : AppColors.borderGrey.withOpacity(0.4),
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F5F7), // Light grey inner box
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Hero(
                              tag: 'product-$index',
                              child: Image.asset(
                                imagePath,
                                fit: BoxFit.contain,
                                width: 140, // Increased image size
                                errorBuilder:
                                    (_, __, ___) => const Icon(
                                      Icons.fastfood,
                                      size: 40,
                                      color: AppColors.primary,
                                    ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(
                                0.04,
                              ), // soft circular background
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              color:
                                  isLiked
                                      ? AppColors.error
                                      : AppColors.textGrey,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -16,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(
                            0.12,
                          ), // translucent halo
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.shopping_bag_outlined,
                            color: AppColors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          weight,
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    price,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}
