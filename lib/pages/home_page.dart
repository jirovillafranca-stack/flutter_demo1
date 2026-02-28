// Import Flutter's material design library
import 'package:flutter/material.dart';


//CART MODEL
class CartItem {
  final String name;
  final String price;
  CartItem({required this.name, required this.price});
}

//Landing Page
class LandingPage extends StatefulWidget {
  @override
  _LandingPageState createState() => _LandingPageState();

}
class _LandingPageState extends State<LandingPage>{
    int _selectedIndex = 0;

    //Cart State
    List<CartItem> cartItems = [];
    void addToCart(String name, String price){
      setState((){
        cartItems.add(CartItem(name: name, price: price));
      });
    }
    // final List<Widget> _pages = [
    //   HomePage(),
    //   OrderPage(),
    //   ProfilePage(),
    // ];
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("My First Mobile App"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        actions: [
          Padding(
            padding:EdgeInsets.all(12),
            child:Center(
              child:Text(
                "Cart:${cartItems.length}",
                style:TextStyle(fontSize: 16),
              )
            )
          )
        ],
      ),

      //body: _pages [_selectedIndex],
      body:IndexedStack(
        index:_selectedIndex,
        children: [
          HomePage(onAddToCart:addToCart),
          OrderPage(cartItems: cartItems),
          ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        //HighLight Navigation icon
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.indigo,
        onTap: (index){
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Order",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],

      ),
    );
  }
}
// PROFILE PAGE
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [

          // ===== HEADER =====
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.lightBlueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.indigo,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Juan Dela Cruz",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "@juandc",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // ===== USER INFO CARD =====
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 5,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.email, color: Colors.indigo),
                    title: Text("Email"),
                    subtitle: Text("juan@email.com"),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.phone, color: Colors.indigo),
                    title: Text("Contact Number"),
                    subtitle: Text("09123456789"),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.location_on, color: Colors.indigo),
                    title: Text("Address"),
                    subtitle: Text("Manila, Philippines"),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 25),

          // ===== ACTION BUTTONS =====
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white, // WHITE TEXT
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.edit),
                  label: Text("Edit Profile"),
                ),

                SizedBox(height: 15),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white, // WHITE TEXT
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.logout),
                  label: Text("Logout"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// HOME PAGE
class HomePage extends StatelessWidget {
  final Function(String, String) onAddToCart;

  HomePage({required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.indigo,
            Colors.lightBlueAccent,
          ],
        ),
      ),
      child: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _itemCard(context, "Burger", "120"),
          _itemCard(context, "Pizza", "50"),
          _itemCard(context, "Pares", "100"),
          _itemCard(context, "Fries", "40"),
          _itemCard(context, "Shawarma", "10"),
        ],
      ),
    );
  }

  //  MOVE ITEM CARD INSIDE THE CLASS
  Widget _itemCard(BuildContext context, String name, String price) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          name,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(price),
        trailing: ElevatedButton(
          onPressed: () {
            onAddToCart(name, price); //
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("$name added to cart"),
                duration: Duration(seconds: 1),
              ),
            );
          },
          child: Text("Order"),
        ),
      ),
    );
  }
}

// ORDER PAGE
class OrderPage extends StatelessWidget {
  final List<CartItem> cartItems;
  OrderPage({required this.cartItems});
  @override
  Widget build(BuildContext context) {
    if (cartItems.isEmpty) {
      return Center(
        child: Text(
          "No Order yet",
          style: TextStyle(fontSize: 18),
        ),
      );
    }
    return ListView.builder(itemCount:cartItems.length,
    itemBuilder:(context,index){
      return ListTile(
        leading: Icon(Icons.fastfood),
      title:Text(cartItems[index].name),
        subtitle: Text(cartItems[index].price),
      );

  },
    );
  }
}