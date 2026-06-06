import 'package:flutter/material.dart';

void main() {
  runApp(const CafeGoApp());
}

class CafeGoApp extends StatelessWidget {
  const CafeGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CafeGo',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class Product {
  final String name;
  final int price;
  final IconData icon;

  Product({
    required this.name,
    required this.price,
    required this.icon,
  });
}

final List<Product> products = [

  Product(
    name: "Nugget",
    price: 45000,
    icon: Icons.fastfood,
  ),

  Product(
    name: "Bakso",
    price: 32000,
    icon: Icons.ramen_dining,
  ),

  Product(
    name: "Sosis",
    price: 62500,
    icon: Icons.lunch_dining,
  ),

  Product(
    name: "Kentang",
    price: 38500,
    icon: Icons.restaurant,
  ),

  Product(
    name: "Burger",
    price: 48000,
    icon: Icons.lunch_dining,
  ),

  Product(
    name: "Pizza",
    price: 70000,
    icon: Icons.local_pizza,
  ),

  Product(
    name: "Es Teh",
    price: 10000,
    icon: Icons.local_drink,
  ),

  Product(
    name: "Kopi",
    price: 22000,
    icon: Icons.coffee,
  ),

  Product(
    name: "Donat",
    price: 12000,
    icon: Icons.bakery_dining,
  ),

  Product(
    name: "Roti Bakar",
    price: 20000,
    icon: Icons.breakfast_dining,
  ),

  Product(
    name: "Mie Goreng",
    price: 25000,
    icon: Icons.ramen_dining,
  ),

  Product(
    name: "Nasi Goreng",
    price: 35000,
    icon: Icons.restaurant_menu,
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  final List<Product> cart = [];

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        backgroundColor:
        const Color(0xFF6C63FF),

        content: Text(
          "${product.name} ditambahkan ke keranjang",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "CafeGo",
        ),

        actions: [

          IconButton(
            icon: Stack(
              children: [

                const Icon(
                  Icons.shopping_cart,
                ),

                if (cart.isNotEmpty)
                  Positioned(
                    right: 0,

                    child: CircleAvatar(
                      radius: 8,

                      backgroundColor:
                      const Color(
                          0xFFFFB84C),

                      child: Text(
                        cart.length
                            .toString(),

                        style:
                        const TextStyle(
                          color:
                          Colors.black,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      CartScreen(
                        cart: cart,
                      ),
                ),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(12),

        child: Column(
          children: [

        TextField(
        decoration:
        InputDecoration(
        hintText:
        "Cari menu...",

          prefixIcon:
          const Icon(
            Icons.search,
          ),

          border:
          OutlineInputBorder(
            borderRadius:
            BorderRadius
                .circular(
                15),
          ),
        ),
      ),

      const SizedBox(
          height: 12),

      Container(
        height: 120,
        width:
        double.infinity,

        padding:
        const EdgeInsets
            .all(16),

        decoration:
        BoxDecoration(
          color:
          const Color(
              0xFFEAE8FF),

          borderRadius:
          BorderRadius
              .circular(
              20),
        ),

        child: const Row(
          children: [

            Expanded(
              child: Text(
                "CafeGo\nPesan Cepat,\nNikmati Hangat ☕",

                style:
                TextStyle(
                  fontSize:
                  20,
                  fontWeight:
                  FontWeight
                      .bold,
                ),
              ),
            ),

            Icon(
              Icons.fastfood,
              size: 60,
              color:
              Color(
                  0xFF6C63FF),
            ),
          ],
        ),
      ),

      const SizedBox(
          height: 12),
            Expanded(
              child: GridView.builder(
                itemCount: products.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.85,
                ),

                itemBuilder:
                    (context, index) {

                  Product product =
                  products[index];

                  return Card(
                    elevation: 3,

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          15),
                    ),

                    child: Padding(
                      padding:
                      const EdgeInsets.all(
                          6),

                      child: Column(
                        children: [

                          Expanded(
                            child: Container(
                              width:
                              double.infinity,

                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                    0xFFEAE8FF),

                                borderRadius:
                                BorderRadius
                                    .circular(
                                    12),
                              ),

                              child: Icon(
                                product.icon,
                                size: 35,
                                color:
                                const Color(
                                    0xFF6C63FF),
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 4),

                          Text(
                            product.name,

                            textAlign:
                            TextAlign.center,

                            maxLines: 1,

                            overflow:
                            TextOverflow
                                .ellipsis,

                            style:
                            const TextStyle(
                              fontSize: 10,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          Text(
                            "Rp ${product.price}",

                            style:
                            const TextStyle(
                              fontSize: 9,
                              color:
                              Color(
                                  0xFF6C63FF),
                            ),
                          ),

                          SizedBox(
                            width:
                            double.infinity,

                            height: 24,

                            child:
                            ElevatedButton(
                              style:
                              ElevatedButton
                                  .styleFrom(
                                backgroundColor:
                                const Color(
                                    0xFFFFD93D),

                                foregroundColor:
                                Colors.black,
                              ),

                              onPressed:
                                  () {
                                addToCart(
                                    product);
                              },

                              child:
                              const Text(
                                "Tambah",
                                style:
                                TextStyle(
                                  fontSize: 8,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class CartScreen extends StatefulWidget {
  final List<Product> cart;

  const CartScreen({
    super.key,
    required this.cart,
  });

  @override
  State<CartScreen> createState() =>
      _CartScreenState();
}

class _CartScreenState
    extends State<CartScreen> {

  double getTotal() {

    double total = 0;

    for (var item in widget.cart) {
      total += item.price;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Keranjang Belanja",
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount:
              widget.cart.length,

              itemBuilder:
                  (context, index) {

                Product product =
                widget.cart[index];

                return Card(
                  margin:
                  const EdgeInsets
                      .all(8),

                  child: ListTile(

                    leading:
                    CircleAvatar(
                      backgroundColor:
                      const Color(
                          0xFFEAE8FF),

                      child: Icon(
                        product.icon,
                        color:
                        const Color(
                            0xFF6C63FF),
                      ),
                    ),

                    title:
                    Text(
                      product.name,
                    ),

                    subtitle:
                    Text(
                      "Rp ${product.price}",
                    ),

                    trailing:
                    IconButton(
                      icon:
                      const Icon(
                        Icons.delete,
                        color:
                        Colors.red,
                      ),

                      onPressed:
                          () {

                        setState(() {

                          widget.cart
                              .removeAt(
                              index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding:
            const EdgeInsets
                .all(16),

            decoration:
            const BoxDecoration(
              color:
              Colors.white,

              boxShadow: [
                BoxShadow(
                  blurRadius: 5,
                  color:
                  Colors.black12,
                ),
              ],
            ),

            child: Column(
              children: [

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,

                  children: [

                    const Text(
                      "Total Belanja",

                      style:
                      TextStyle(
                        fontSize:
                        18,

                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),

                    Text(
                      "Rp ${getTotal().toStringAsFixed(0)}",

                      style:
                      const TextStyle(
                        fontSize:
                        18,

                        color:
                        Color(
                            0xFF6C63FF),

                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                    height: 15),

                SizedBox(
                  width:
                  double.infinity,

                  child:
                  ElevatedButton(
                    style:
                    ElevatedButton
                        .styleFrom(
                      backgroundColor:
                      const Color(
                          0xFF6C63FF),

                      foregroundColor:
                      Colors.white,
                    ),

                    onPressed:
                        () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) =>
                              CheckoutScreen(
                                total:
                                getTotal(),
                              ),
                        ),
                      );
                    },

                    child:
                    const Text(
                      "Checkout",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class CheckoutScreen extends StatelessWidget {
  final double total;

  const CheckoutScreen({
    super.key,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Pembayaran",
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.payment,
              size: 100,
              color:
              Color(0xFF6C63FF),
            ),

            const SizedBox(
                height: 20),

            const Text(
              "Total Pembayaran",

              style: TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 10),

            Text(
              "Rp ${total.toStringAsFixed(0)}",

              style:
              const TextStyle(
                fontSize: 28,
                color:
                Color(0xFF6C63FF),
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 30),

            SizedBox(
              width:
              double.infinity,

              child:
              ElevatedButton(
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  const Color(
                      0xFFFFB84C),

                  foregroundColor:
                  Colors.black,
                ),

                onPressed:
                    () {

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder:
                          (_) =>
                      const SuccessScreen(),
                    ),
                  );
                },

                child:
                const Text(
                  "Bayar Sekarang",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Center(
        child: Padding(
          padding:
          const EdgeInsets.all(
              20),

          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.check_circle,
                size: 140,
                color:
                Color(0xFF6C63FF),
              ),

              const SizedBox(
                  height: 20),

              const Text(
                "Pembelian Berhasil 🎉",

                textAlign:
                TextAlign.center,

                style: TextStyle(
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 10),

              const Text(
                "Terima kasih telah berbelanja di CafeGo",

                textAlign:
                TextAlign.center,
              ),

              const SizedBox(
                  height: 30),

              SizedBox(
                width:
                double.infinity,

                child:
                ElevatedButton(
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    const Color(
                        0xFF6C63FF),

                    foregroundColor:
                    Colors.white,
                  ),

                  onPressed:
                      () {

                    Navigator.popUntil(
                      context,
                          (route) =>
                      route.isFirst,
                    );
                  },

                  child:
                  const Text(
                    "Kembali ke Beranda",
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