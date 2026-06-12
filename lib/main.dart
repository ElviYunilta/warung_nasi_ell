import 'package:flutter/material.dart';

void main() {
  runApp(const WarungNasiApp());
}

class WarungNasiApp extends StatelessWidget {
  const WarungNasiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warung Nasi ElviYuniltapcy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFFFF4F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E63),
        ),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class FoodItem {
  final String name;
  final String category;
  final String image;
  final int price;
  final String description;

  const FoodItem({
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.description,
  });
}

class CartItem {
  final FoodItem item;
  int quantity;

  CartItem({
    required this.item,
    this.quantity = 1,
  });
}

final List<FoodItem> menuItems = [
  const FoodItem(
    name: 'Nasi Uduk',
    category: 'Makanan',
    image: 'assets/images/nasi_uduk.png',
    price: 12000,
    description: 'Nasi gurih dengan lauk sederhana dan sambal khas.',
  ),
  const FoodItem(
    name: 'Nasi Kuning',
    category: 'Makanan',
    image: 'assets/images/nasi_kuning.png',
    price: 13000,
    description: 'Nasi kuning harum dengan lauk pelengkap.',
  ),
  const FoodItem(
    name: 'Nasi Liwet',
    category: 'Makanan',
    image: 'assets/images/nasi_liwet.png',
    price: 15000,
    description: 'Nasi liwet gurih dengan cita rasa rumahan.',
  ),
  const FoodItem(
    name: 'Nasi Kebuli',
    category: 'Makanan',
    image: 'assets/images/nasi_kebuli.png',
    price: 18000,
    description: 'Nasi rempah dengan aroma khas dan lauk lezat.',
  ),
  const FoodItem(
    name: 'Nasi Goreng',
    category: 'Makanan',
    image: 'assets/images/nasi_goreng.png',
    price: 14000,
    description: 'Nasi goreng spesial dengan bumbu khas warung.',
  ),
  const FoodItem(
    name: 'Nasi Bakar',
    category: 'Makanan',
    image: 'assets/images/nasi_bakar.png',
    price: 16000,
    description: 'Nasi berbumbu yang dibakar dengan aroma daun pisang.',
  ),
  const FoodItem(
    name: 'Nasi Padang',
    category: 'Makanan',
    image: 'assets/images/nasi_padang.png',
    price: 18000,
    description: 'Nasi padang lengkap dengan lauk dan sambal.',
  ),
  const FoodItem(
    name: 'Nasi Putih',
    category: 'Makanan',
    image: 'assets/images/nasi_putih.png',
    price: 5000,
    description: 'Nasi putih hangat sebagai pelengkap lauk.',
  ),
  const FoodItem(
    name: 'Es Teh',
    category: 'Minuman',
    image: 'assets/images/es_teh.png',
    price: 5000,
    description: 'Es teh manis segar.',
  ),
  const FoodItem(
    name: 'Es Jeruk',
    category: 'Minuman',
    image: 'assets/images/es_jeruk.png',
    price: 7000,
    description: 'Minuman jeruk segar dingin.',
  ),
  const FoodItem(
    name: 'Air Mineral',
    category: 'Minuman',
    image: 'assets/images/air_mineral.png',
    price: 4000,
    description: 'Air mineral botol.',
  ),
  const FoodItem(
    name: 'Kopi',
    category: 'Minuman',
    image: 'assets/images/kopi.png',
    price: 8000,
    description: 'Kopi hangat untuk menemani makanan.',
  ),
];

String formatRupiah(int value) {
  return 'Rp$value';
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedNavbar = 0;
  String selectedCategory = 'Semua';
  String searchQuery = '';
  FoodItem selectedFood = menuItems.first;
  final List<CartItem> cart = [];

  int get totalPrice {
    int total = 0;
    for (final cartItem in cart) {
      total += cartItem.item.price * cartItem.quantity;
    }
    return total;
  }

  List<FoodItem> get filteredMenu {
    return menuItems.where((item) {
      final matchCategory =
          selectedCategory == 'Semua' || item.category == selectedCategory;
      final matchSearch =
          item.name.toLowerCase().contains(searchQuery.toLowerCase());
      return matchCategory && matchSearch;
    }).toList();
  }

  void addToCart(FoodItem item) {
    final index = cart.indexWhere((cartItem) => cartItem.item.name == item.name);

    setState(() {
      if (index >= 0) {
        cart[index].quantity++;
      } else {
        cart.add(CartItem(item: item));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} ditambahkan ke keranjang'),
        backgroundColor: const Color(0xFFE91E63),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void removeFromCart(FoodItem item) {
    final index = cart.indexWhere((cartItem) => cartItem.item.name == item.name);

    if (index >= 0) {
      setState(() {
        if (cart[index].quantity > 1) {
          cart[index].quantity--;
        } else {
          cart.removeAt(index);
        }
      });
    }
  }

  void clearCart() {
    setState(() {
      cart.clear();
    });
  }

  void openPaymentPage() {
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Keranjang masih kosong'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentPage(
          cart: cart,
          total: totalPrice,
          onPaymentSuccess: clearCart,
        ),
      ),
    );
  }

  Widget buildBody() {
    if (selectedNavbar == 0) {
      return HomeContent(
        selectedCategory: selectedCategory,
        searchQuery: searchQuery,
        selectedFood: selectedFood,
        filteredMenu: filteredMenu,
        cart: cart,
        totalPrice: totalPrice,
        onSearchChanged: (value) {
          setState(() {
            searchQuery = value;
          });
        },
        onCategorySelected: (value) {
          setState(() {
            selectedCategory = value;
          });
        },
        onFoodSelected: (item) {
          setState(() {
            selectedFood = item;
          });
        },
        onAddToCart: addToCart,
        onRemoveFromCart: removeFromCart,
        onCheckout: openPaymentPage,
      );
    }

    if (selectedNavbar == 1) {
      return MenuPage(
        filteredMenu: menuItems,
        onAddToCart: addToCart,
        onFoodSelected: (item) {
          setState(() {
            selectedFood = item;
            selectedNavbar = 0;
          });
        },
      );
    }

    if (selectedNavbar == 2) {
      return CartPage(
        cart: cart,
        totalPrice: totalPrice,
        onAdd: addToCart,
        onRemove: removeFromCart,
        onCheckout: openPaymentPage,
      );
    }

    return const InfoPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: buildBody()),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedNavbar,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFE91E63),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        onTap: (index) {
          setState(() {
            selectedNavbar = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu_rounded),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_rounded),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_rounded),
            label: 'Info',
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final String selectedCategory;
  final String searchQuery;
  final FoodItem selectedFood;
  final List<FoodItem> filteredMenu;
  final List<CartItem> cart;
  final int totalPrice;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onCategorySelected;
  final ValueChanged<FoodItem> onFoodSelected;
  final ValueChanged<FoodItem> onAddToCart;
  final ValueChanged<FoodItem> onRemoveFromCart;
  final VoidCallback onCheckout;

  const HomeContent({
    super.key,
    required this.selectedCategory,
    required this.searchQuery,
    required this.selectedFood,
    required this.filteredMenu,
    required this.cart,
    required this.totalPrice,
    required this.onSearchChanged,
    required this.onCategorySelected,
    required this.onFoodSelected,
    required this.onAddToCart,
    required this.onRemoveFromCart,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 700;

        if (isWide) {
          return Row(
            children: [
              Expanded(
                flex: 5,
                child: MenuHomePanel(
                  selectedCategory: selectedCategory,
                  filteredMenu: filteredMenu,
                  onSearchChanged: onSearchChanged,
                  onCategorySelected: onCategorySelected,
                  onFoodSelected: onFoodSelected,
                  onAddToCart: onAddToCart,
                ),
              ),
              Expanded(
                flex: 4,
                child: FoodDetailPanel(
                  selectedFood: selectedFood,
                  onAddToCart: onAddToCart,
                ),
              ),
              Expanded(
                flex: 4,
                child: CartSummaryPanel(
                  cart: cart,
                  totalPrice: totalPrice,
                  onAdd: onAddToCart,
                  onRemove: onRemoveFromCart,
                  onCheckout: onCheckout,
                ),
              ),
            ],
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              MenuHomePanel(
                selectedCategory: selectedCategory,
                filteredMenu: filteredMenu,
                onSearchChanged: onSearchChanged,
                onCategorySelected: onCategorySelected,
                onFoodSelected: onFoodSelected,
                onAddToCart: onAddToCart,
              ),
              const SizedBox(height: 16),
              FoodDetailPanel(
                selectedFood: selectedFood,
                onAddToCart: onAddToCart,
              ),
              const SizedBox(height: 16),
              CartSummaryPanel(
                cart: cart,
                totalPrice: totalPrice,
                onAdd: onAddToCart,
                onRemove: onRemoveFromCart,
                onCheckout: onCheckout,
              ),
            ],
          ),
        );
      },
    );
  }
}

class MenuHomePanel extends StatelessWidget {
  final String selectedCategory;
  final List<FoodItem> filteredMenu;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onCategorySelected;
  final ValueChanged<FoodItem> onFoodSelected;
  final ValueChanged<FoodItem> onAddToCart;

  const MenuHomePanel({
    super.key,
    required this.selectedCategory,
    required this.filteredMenu,
    required this.onSearchChanged,
    required this.onCategorySelected,
    required this.onFoodSelected,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final categories = ['Semua', 'Makanan', 'Minuman'];

    return Container(
      padding: const EdgeInsets.all(18),
      color: const Color(0xFFFFF4F8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeaderWidget(),
          const SizedBox(height: 20),
          const Text(
            'Mau makan apa hari ini?',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D1B24),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pilih menu favoritmu di Warung Nasi ElviYuniltapcy',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: 'Cari makanan atau minuman',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Kategori',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D1B24),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: categories.map((category) {
              final isSelected = selectedCategory == category;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  selectedColor: const Color(0xFFE91E63),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                  backgroundColor: Colors.white,
                  onSelected: (_) => onCategorySelected(category),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredMenu.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 190,
              mainAxisExtent: 230,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
            ),
            itemBuilder: (context, index) {
              final item = filteredMenu[index];

              return FoodCard(
                item: item,
                onTap: () => onFoodSelected(item),
                onAdd: () => onAddToCart(item),
              );
            },
          ),
        ],
      ),
    );
  }
}

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.menu_rounded,
          color: Color(0xFFE91E63),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.storefront_rounded,
                size: 18,
                color: Color(0xFFE91E63),
              ),
              SizedBox(width: 6),
              Text(
                'ElviYuniltapcy',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D1B24),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class FoodCard extends StatelessWidget {
  final FoodItem item;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const FoodCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.08),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Image.asset(
                  item.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4EF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.image_not_supported_rounded,
                        color: Color(0xFFE91E63),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D1B24),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.category,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black45,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  formatRupiah(item.price),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE91E63),
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: onAdd,
                  child: Container(
                    padding: const EdgeInsets.all(7),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE91E63),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 17,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FoodDetailPanel extends StatelessWidget {
  final FoodItem selectedFood;
  final ValueChanged<FoodItem> onAddToCart;

  const FoodDetailPanel({
    super.key,
    required this.selectedFood,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.10),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFFFFE4EF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.favorite_rounded,
                color: Color(0xFFE91E63),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Image.asset(
              selectedFood.image,
              height: 170,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE4EF),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.restaurant_rounded,
                    size: 60,
                    color: Color(0xFFE91E63),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  selectedFood.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D1B24),
                  ),
                ),
              ),
              Text(
                formatRupiah(selectedFood.price),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE91E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            selectedFood.description,
            style: const TextStyle(
              height: 1.5,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              DetailInfoBox(
                title: 'Kategori',
                value: selectedFood.category,
                icon: Icons.category_rounded,
              ),
              const SizedBox(width: 12),
              const DetailInfoBox(
                title: 'Status',
                value: 'Tersedia',
                icon: Icons.check_circle_rounded,
              ),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () => onAddToCart(selectedFood),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE91E63),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                'Tambah ke Keranjang',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailInfoBox extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const DetailInfoBox({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF4F8),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: const Color(0xFFE91E63),
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.black45,
                    ),
                  ),
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D1B24),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartSummaryPanel extends StatelessWidget {
  final List<CartItem> cart;
  final int totalPrice;
  final ValueChanged<FoodItem> onAdd;
  final ValueChanged<FoodItem> onRemove;
  final VoidCallback onCheckout;

  const CartSummaryPanel({
    super.key,
    required this.cart,
    required this.totalPrice,
    required this.onAdd,
    required this.onRemove,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.10),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Keranjang Pesanan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D1B24),
            ),
          ),
          const SizedBox(height: 14),
          if (cart.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4F8),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                'Belum ada pesanan.',
                style: TextStyle(color: Colors.black54),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: cart.length,
              separatorBuilder: (_, __) => const Divider(height: 20),
              itemBuilder: (context, index) {
                final cartItem = cart[index];

                return Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        cartItem.item.image,
                        width: 52,
                        height: 52,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 52,
                            height: 52,
                            color: const Color(0xFFFFE4EF),
                            child: const Icon(
                              Icons.restaurant,
                              color: Color(0xFFE91E63),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        cartItem.item.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D1B24),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => onRemove(cartItem.item),
                      icon: const Icon(Icons.remove_circle_outline),
                      color: const Color(0xFFE91E63),
                    ),
                    Text('${cartItem.quantity}'),
                    IconButton(
                      onPressed: () => onAdd(cartItem.item),
                      icon: const Icon(Icons.add_circle),
                      color: const Color(0xFFE91E63),
                    ),
                  ],
                );
              },
            ),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text(
                'Total',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D1B24),
                ),
              ),
              const Spacer(),
              Text(
                formatRupiah(totalPrice),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE91E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: onCheckout,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE91E63),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                'Lanjut Pembayaran',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  final List<FoodItem> filteredMenu;
  final ValueChanged<FoodItem> onAddToCart;
  final ValueChanged<FoodItem> onFoodSelected;

  const MenuPage({
    super.key,
    required this.filteredMenu,
    required this.onAddToCart,
    required this.onFoodSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeaderWidget(),
          const SizedBox(height: 20),
          const Text(
            'Semua Menu',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D1B24),
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredMenu.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 190,
              mainAxisExtent: 230,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
            ),
            itemBuilder: (context, index) {
              final item = filteredMenu[index];

              return FoodCard(
                item: item,
                onTap: () => onFoodSelected(item),
                onAdd: () => onAddToCart(item),
              );
            },
          ),
        ],
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  final List<CartItem> cart;
  final int totalPrice;
  final ValueChanged<FoodItem> onAdd;
  final ValueChanged<FoodItem> onRemove;
  final VoidCallback onCheckout;

  const CartPage({
    super.key,
    required this.cart,
    required this.totalPrice,
    required this.onAdd,
    required this.onRemove,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: CartSummaryPanel(
        cart: cart,
        totalPrice: totalPrice,
        onAdd: onAdd,
        onRemove: onRemove,
        onCheckout: onCheckout,
      ),
    );
  }
}

class PaymentPage extends StatefulWidget {
  final List<CartItem> cart;
  final int total;
  final VoidCallback onPaymentSuccess;

  const PaymentPage({
    super.key,
    required this.cart,
    required this.total,
    required this.onPaymentSuccess,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String paymentMethod = 'Kasir';

  void finishPayment() {
    final queueNumber = DateTime.now().millisecondsSinceEpoch % 900 + 100;

    widget.onPaymentSuccess();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SuccessPage(
          queueNumber: queueNumber,
          paymentMethod: paymentMethod,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartCopy = List<CartItem>.from(widget.cart);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF4F8),
      appBar: AppBar(
        title: const Text('Pembayaran'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF4F8),
        foregroundColor: const Color(0xFF2D1B24),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ringkasan Pesanan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D1B24),
                ),
              ),
              const SizedBox(height: 14),
              ...cartCopy.map((cartItem) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${cartItem.item.name} x${cartItem.quantity}',
                          style: const TextStyle(color: Colors.black87),
                        ),
                      ),
                      Text(
                        formatRupiah(cartItem.item.price * cartItem.quantity),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D1B24),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const Divider(height: 28),
              Row(
                children: [
                  const Text(
                    'Total Bayar',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D1B24),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    formatRupiah(widget.total),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE91E63),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Metode Pembayaran',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D1B24),
                ),
              ),
              const SizedBox(height: 12),
              PaymentOption(
                title: 'Bayar di Kasir',
                subtitle: 'User membayar langsung di kasir warung.',
                icon: Icons.store_rounded,
                value: 'Kasir',
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() {
                    paymentMethod = value;
                  });
                },
              ),
              const SizedBox(height: 12),
              PaymentOption(
                title: 'Transfer',
                subtitle: 'User melakukan pembayaran melalui transfer.',
                icon: Icons.account_balance_wallet_rounded,
                value: 'Transfer',
                groupValue: paymentMethod,
                onChanged: (value) {
                  setState(() {
                    paymentMethod = value;
                  });
                },
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: finishPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE91E63),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    'Bayar Sekarang',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PaymentOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String value;
  final String groupValue;
  final ValueChanged<String> onChanged;

  const PaymentOption({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final selected = value == groupValue;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFE4EF) : const Color(0xFFFFF8FA),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? const Color(0xFFE91E63) : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: const Color(0xFFE91E63),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D1B24),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: groupValue,
              activeColor: const Color(0xFFE91E63),
              onChanged: (value) {
                if (value != null) {
                  onChanged(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {
  final int queueNumber;
  final String paymentMethod;

  const SuccessPage({
    super.key,
    required this.queueNumber,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4F8),
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(22),
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.pink.withOpacity(0.12),
                  blurRadius: 28,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFE4EF),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_rounded,
                    size: 72,
                    color: Color(0xFFE91E63),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Pembayaran Berhasil',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D1B24),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Metode pembayaran: $paymentMethod',
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Nomor Antrean Anda',
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$queueNumber',
                  style: const TextStyle(
                    fontSize: 46,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE91E63),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Pesanan anda sedang dibuat, tunggu pelayan mengantar makanan anda di meja anda 😊.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    height: 1.5,
                    fontSize: 15,
                    color: Color(0xFF2D1B24),
                  ),
                ),
                const SizedBox(height: 26),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const MainPage()),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE91E63),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'Kembali ke Beranda',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderWidget(),
            SizedBox(height: 22),
            Text(
              'Tentang Aplikasi',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D1B24),
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Warung Nasi ElviYuniltapcy adalah aplikasi pemesanan makanan sederhana berbasis Flutter. User dapat memilih menu makanan dan minuman, memasukkan pesanan ke keranjang, memilih metode pembayaran, lalu mendapatkan nomor antrean.',
              style: TextStyle(
                height: 1.6,
                color: Colors.black54,
              ),
            ),
            SizedBox(height: 18),
            Text(
              'Fitur Utama:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D1B24),
              ),
            ),
            SizedBox(height: 8),
            Text('• Menampilkan menu makanan dan minuman'),
            Text('• Detail menu'),
            Text('• Keranjang pesanan'),
            Text('• Pembayaran di kasir atau transfer'),
            Text('• Nomor antrean setelah pembayaran berhasil'),
            Text('• Tanpa fitur akun/login'),
          ],
        ),
      ),
    );
  }
}