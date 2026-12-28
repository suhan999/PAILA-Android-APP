import 'package:material_ui/material_ui.dart';
import 'package:paila_app/pages/cart_page.dart';
import 'package:paila_app/pages/profile_page.dart';
import 'package:paila_app/pages/shop_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;
  bool showHome = true;

  List<Widget> bottomScreens = [ShopPage(), CartPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: showHome ? HomeDashboard() : bottomScreens[selectedIndex - 1],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
            showHome = index == 0;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Shop'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Transform.translate(
                    offset: Offset(-12, 0),
                    child: Image.asset(
                      'assets/images/paila_logo.png',
                      width: 110,
                    ),
                  ),
                  Transform.translate(
                    offset: Offset(12, 0),
                    child: Row(
                      children: [
                        Icon(Icons.notifications_none),
                        SizedBox(width: 15),
                        Icon(Icons.person_outline),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text(
                'Hello',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 6),

              Text(
                'Find shoes you can trust.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              SizedBox(height: 18),

              TextField(
                decoration: InputDecoration(
                  hintText: 'Search shoes',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 18),

              Container(
                width: double.infinity,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/store2.png',
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 20),

              Text(
                'Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: CategoryCard(
                      categoryName: 'Sneakers',
                      icon: Icons.directions_run,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CategoryCard(
                      categoryName: 'Sports',
                      icon: Icons.sports_basketball,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CategoryCard(
                      categoryName: 'Casual',
                      icon: Icons.shopping_bag_outlined,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text(
                'New Shoes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 12),

              ListView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  ShoeCard(
                    shoeName: 'Nike Air Max 90',
                    shoePrice: 'Rs. 12,500',
                    shoeType: 'Original',
                    imagePath: 'assets/nike_air_max90.png',
                  ),
                  ShoeCard(
                    shoeName: 'Adidas Samba',
                    shoePrice: 'Rs. 9,800',
                    shoeType: 'Original',
                    imagePath: 'assets/images/nike_samba.png',
                  ),
                  ShoeCard(
                    shoeName: 'Jordan Low Replica',
                    shoePrice: 'Rs. 5,500',
                    shoeType: 'Verified Replica',
                    imagePath: 'assets/images/jordan_low.png',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String categoryName;
  final IconData icon;

  const CategoryCard({
    super.key,
    required this.categoryName,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 26),
          SizedBox(height: 6),
          Text(categoryName, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class ShoeCard extends StatelessWidget {
  final String shoeName;
  final String shoePrice;
  final String shoeType;
  final String imagePath;

  const ShoeCard({
    super.key,
    required this.shoeName,
    required this.shoePrice,
    required this.shoeType,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 95,
            height: 95,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E0E0),
              borderRadius: BorderRadius.circular(8),
            ),
            child: imagePath == ''
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image_outlined, size: 35, color: Colors.grey),
                      SizedBox(height: 4),
                      Text(
                        'Shoe image',
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      imagePath,
                      width: 95,
                      height: 95,
                      fit: BoxFit.cover,
                    ),
                  ),
          ),

          SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shoeName,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  shoePrice,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2F2F2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(shoeType, style: TextStyle(fontSize: 11)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
