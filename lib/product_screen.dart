import 'package:flutter/material.dart';
import 'package:flutter_api_integration/models/product_model.dart';
import 'services/api_service.dart';

// Ubah ke StatefulWidget ya bang
class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late Future<List<ProductModel>> futureProducts;

  @override
  void initState() {
    super.initState();
    futureProducts = ApiService.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Fetch API'),
        backgroundColor: Colors.blueAccent,
      ),
      // Ganti Placeholder dengan FutureBuilder
      body: FutureBuilder<List<ProductModel>>(
        future: futureProducts,
        builder: (context, snapshot) {
          // 1. Kalo lagi loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Kalo dapet error
          if (snapshot.hasError) {
            return Center(
              child: Text('Waduh error bang: ${snapshot.error}'),
            );
          }

          // 3. Kalo datanya berhasil ditarik
          if (snapshot.hasData) {
            final products = snapshot.data!;
            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final item = products[index];

                // Strukturnya tetep inline gini aja biar gampang dibaca
                return ListTile(
                  leading: Image.network(
                    item.imageUrl,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                  title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Rp ${item.price}'),
                );
              },
            );
          }

          // 4. Kalo API-nya jalan tapi datanya kosong
          return const Center(child: Text('Nggak ada produk.'));
        },
      ),
    );
  }
}