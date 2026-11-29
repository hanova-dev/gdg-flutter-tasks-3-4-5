// Week 5 — Navigation & Multiple Screens
// Task: Multi-Screen App (Home, Details, Profile, Settings)
// Covers: Navigator.push(), Navigator.pop(), routes, named routes,
// passing data between screens, BottomNavigationBar, navigation flow.

import 'package:flutter/material.dart';

void main() {
  runApp(const ShopApp());
}

// ---------------- Model ----------------
class Product {
  final String name;
  final double price;
  final String description;
  final IconData icon;
  final Color color;

  const Product({
    required this.name,
    required this.price,
    required this.description,
    required this.icon,
    required this.color,
  });
}

const List<Product> products = [
  Product(
    name: 'Wireless Headphones',
    price: 4999,
    description: 'Noise-cancelling over-ear headphones with 30h battery life.',
    icon: Icons.headphones,
    color: Colors.deepPurple,
  ),
  Product(
    name: 'Smart Watch',
    price: 7499,
    description: 'Tracks steps, heart rate and sleep. Water resistant.',
    icon: Icons.watch,
    color: Colors.teal,
  ),
  Product(
    name: 'Laptop Bag',
    price: 2499,
    description: 'Fits 15.6" laptops, with padded straps and USB port.',
    icon: Icons.work_outline,
    color: Colors.brown,
  ),
  Product(
    name: 'Mechanical Keyboard',
    price: 8999,
    description: 'RGB backlit keyboard with blue switches.',
    icon: Icons.keyboard,
    color: Colors.indigo,
  ),
  Product(
    name: 'DSLR Camera',
    price: 89999,
    description: '24MP camera with 18-55mm lens. Great for beginners.',
    icon: Icons.camera_alt,
    color: Colors.orange,
  ),
];

// ---------------- App with named routes ----------------
class ShopApp extends StatefulWidget {
  const ShopApp({super.key});

  @override
  State<ShopApp> createState() => _ShopAppState();
}

class _ShopAppState extends State<ShopApp> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Multi-Screen App',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (context) => MainShell(
              darkMode: darkMode,
              onDarkModeChanged: (v) => setState(() => darkMode = v),
            ),
        // Named route — product is passed via arguments
        ProductDetailsScreen.routeName: (context) =>
            const ProductDetailsScreen(),
      },
    );
  }
}

// ---------------- BottomNavigationBar shell ----------------
class MainShell extends StatefulWidget {
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const MainShell({
    super.key,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final List<Product> _cart = [];

  void _addToCart(Product product) {
    setState(() => _cart.add(product));
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onAddToCart: _addToCart),
      ProfileScreen(cartCount: _cart.length),
      SettingsScreen(
        darkMode: widget.darkMode,
        onDarkModeChanged: widget.onDarkModeChanged,
      ),
    ];
    final titles = ['Home', 'Profile', 'Settings'];

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_currentIndex]),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Badge(
              label: Text('${_cart.length}'),
              isLabelVisible: _cart.isNotEmpty,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// ---------------- Home Screen ----------------
class HomeScreen extends StatelessWidget {
  final ValueChanged<Product> onAddToCart;

  const HomeScreen({super.key, required this.onAddToCart});

  Future<void> _openDetails(BuildContext context, Product product) async {
    // Push named route and pass the selected product as an argument.
    // Wait for a result that the Details screen returns with Navigator.pop().
    final added = await Navigator.pushNamed(
      context,
      ProductDetailsScreen.routeName,
      arguments: product,
    );
    if (added == true) {
      onAddToCart(product);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} added to cart')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: product.color.withValues(alpha: 0.15),
              child: Icon(product.icon, color: product.color),
            ),
            title: Text(product.name),
            subtitle: Text('Rs. ${product.price.toStringAsFixed(0)}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _openDetails(context, product),
          ),
        );
      },
    );
  }
}

// ---------------- Product Details Screen ----------------
class ProductDetailsScreen extends StatelessWidget {
  static const routeName = '/details';

  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Receive data passed from Home screen
    final product = ModalRoute.of(context)!.settings.arguments as Product;

    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: product.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(product.icon, size: 100, color: product.color),
            ),
            const SizedBox(height: 24),
            Text(
              product.name,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Rs. ${product.price.toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 20,
                color: product.color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(product.description),
            const Spacer(),
            ElevatedButton.icon(
              // Go back and return a result to the previous screen
              onPressed: () => Navigator.pop(context, true),
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Add to Cart'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Profile Screen ----------------
class ProfileScreen extends StatelessWidget {
  final int cartCount;

  const ProfileScreen({super.key, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const CircleAvatar(
          radius: 45,
          child: Icon(Icons.person, size: 50),
        ),
        const SizedBox(height: 12),
        const Text(
          'Hanan bin Saleh',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Text(
          'hanan@example.com',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Items in cart'),
            trailing: Text(
              '$cartCount',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.location_on),
            title: Text('Address'),
            subtitle: Text('Attock, Pakistan'),
          ),
        ),
      ],
    );
  }
}

// ---------------- Settings Screen ----------------
class SettingsScreen extends StatefulWidget {
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const SettingsScreen({
    super.key,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.dark_mode),
          title: const Text('Dark mode'),
          value: widget.darkMode,
          onChanged: widget.onDarkModeChanged,
        ),
        SwitchListTile(
          secondary: const Icon(Icons.notifications),
          title: const Text('Notifications'),
          value: _notifications,
          onChanged: (v) => setState(() => _notifications = v),
        ),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: const Text('About'),
          subtitle: const Text('GDG Flutter — Week 5 task'),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AboutScreen()),
          ),
        ),
      ],
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Multi-Screen App built for GDG on Campus COMSATS Attock.\n'
            'Uses Navigator.push/pop, named routes and BottomNavigationBar.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
