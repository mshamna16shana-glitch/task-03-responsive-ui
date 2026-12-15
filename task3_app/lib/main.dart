import 'package:flutter/material.dart';

void main() => runApp(MyApp());

// CART DATA - ella screen kum share aagum
class CartData {
  static List<Map> items = [];
}

class AppTheme {
  static final light = ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.deepPurple,
    scaffoldBackgroundColor: Colors.white,
  );
  static final dark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.deepPurpleAccent,
    scaffoldBackgroundColor: Color(0xFF121212),
  );
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: OnboardingScreen(
        onToggleTheme: () => setState(() => isDark = !isDark),
        isDark: isDark,
      ),
    );
  }
}

// 1. ONBOARDING
class OnboardingScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;
  OnboardingScreen({required this.onToggleTheme, required this.isDark});
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(w * 0.08),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_bag, size: w * 0.3, color: Colors.deepPurple),
              SizedBox(height: 20),
              Text("Welcome to Shop App", style: TextStyle(fontSize: w * 0.07, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text("Best products at best price"),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => HomeScreen(onToggleTheme: onToggleTheme, isDark: isDark)));
                },
                child: Text("Get Started"),
                style: ElevatedButton.styleFrom(minimumSize: Size(w * 0.7, 50)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 2. HOME FEED
class HomeScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;
  HomeScreen({required this.onToggleTheme, required this.isDark});
  final items = [
    {"name": "Headphones", "price": "₹1,999", "icon": Icons.headphones},
    {"name": "Watch", "price": "₹2,499", "icon": Icons.watch},
    {"name": "Shoes", "price": "₹1,299", "icon": Icons.directions_run},
    {"name": "Bag", "price": "₹899", "icon": Icons.backpack},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Feed"),
        actions: [
          // CART BUTTON - PUTHUSU
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen()));
            },
          ),
          IconButton(icon: Icon(Icons.person), onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen(onToggleTheme: onToggleTheme, isDark: isDark)));
          }),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int count = constraints.maxWidth > 600 ? 2 : 1;
          return GridView.builder(
            padding: EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: count, childAspectRatio: 1.2),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(context, PageRouteBuilder(
                    pageBuilder: (_, __, ___) => DetailsScreen(item: items[index]),
                    transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
                  ));
                },
                child: Card(
                  elevation: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(items[index]["icon"] as IconData, size: 50, color: Colors.deepPurple),
                      SizedBox(height: 10),
                      Text(items[index]["name"] as String, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text(items[index]["price"] as String),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// 3. DETAILS
class DetailsScreen extends StatefulWidget {
  final Map item;
  DetailsScreen({required this.item});
  @override
  _DetailsScreenState createState() => _DetailsScreenState();
}
class _DetailsScreenState extends State<DetailsScreen> {
  bool liked = false;
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item["name"]),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen()));
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              height: liked ? 220 : 180,
              width: w,
              decoration: BoxDecoration(color: Colors.deepPurple.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
              child: Icon(widget.item["icon"], size: 100, color: Colors.deepPurple),
            ),
            SizedBox(height: 20),
            Text(widget.item["name"], style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            Text(widget.item["price"], style: TextStyle(fontSize: 20, color: Colors.green)),
            SizedBox(height: 10),
            Text("High quality product with best reviews."),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => liked = !liked),
              child: Text(liked ? "Liked ❤️" : "Like Product"),
            ),
            SizedBox(height: 10),
            // ADD TO CART BUTTON - PUTHUSU
            ElevatedButton(
              onPressed: () {
                CartData.items.add(widget.item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${widget.item["name"]} added to Cart!")),
                );
              },
              child: Text("Add to Cart 🛒"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, minimumSize: Size(w * 0.7, 50)),
            ),
          ],
        ),
      ),
    );
  }
}

// 4. CART SCREEN - PUTHUSU
class CartScreen extends StatefulWidget {
  @override
  _CartScreenState createState() => _CartScreenState();
}
class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Cart (${CartData.items.length})")),
      body: CartData.items.isEmpty
          ? Center(child: Text("Cart is empty.\nGo and add products!", textAlign: TextAlign.center, style: TextStyle(fontSize: 18)))
          : ListView.builder(
              itemCount: CartData.items.length,
              itemBuilder: (context, index) {
                var item = CartData.items[index];
                return ListTile(
                  leading: Icon(item["icon"], color: Colors.deepPurple),
                  title: Text(item["name"]),
                  subtitle: Text(item["price"]),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => setState(() => CartData.items.removeAt(index)),
                  ),
                );
              },
            ),
    );
  }
}

// 5. PROFILE
class ProfileScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;
  ProfileScreen({required this.onToggleTheme, required this.isDark});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 60, child: Icon(Icons.person, size: 60)),
            SizedBox(height: 15),
            Text("Your Name", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("student@gmail.com"),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Dark Mode"),
                Switch(value: isDark, onChanged: (_) => onToggleTheme()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}