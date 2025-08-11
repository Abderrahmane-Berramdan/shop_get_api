import 'package:flutter/material.dart';
import 'package:shop_ease_api_demo/model/product_model.dart';
import 'package:shop_ease_api_demo/screens/product_detail.dart';
import 'package:shop_ease_api_demo/service/product_api.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = true;
  List<ProductModel> productsList = [];

  Future<void> fetchProducts() async {
    setState(() {
      isLoading = true;
    });
    final response = await ProductApi.fetchProducts();
    setState(() {
      productsList = response;
    });
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "E-Commerce App From Get API",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Visibility(
        visible: isLoading,
        replacement: RefreshIndicator(
          onRefresh: fetchProducts,
          child: ListView.builder(
            padding: EdgeInsets.all(15),
            shrinkWrap: true,
            itemCount: productsList.length,
            itemBuilder: (context, i) {
              ProductModel product = productsList[i];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ProductDetail(product: product),
                      ),
                    );
                  },
                  child: Material(
                    elevation: 1,
                    borderRadius: BorderRadius.circular(20),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(5),
                          child: Hero(
                            tag: product.images[0],
                            child: CircleAvatar(
                              radius: 45,
                              backgroundImage: NetworkImage(product.images[0]),
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width / 2,
                          child: Column(
                            spacing: 8,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title,
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                spacing: 8,
                                children: [
                                  Text(
                                    "\$${product.price}",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                        size: 20,
                                      ),
                                      Text(
                                        "${product.rating}",
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
