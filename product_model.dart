class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      // ===================================================================
      // 3. JIKA NAMA KOLOM DI API BARU BEDA, GANTI TEKS DI DALAM json['...']
      // ===================================================================
      id: json['id'] ?? 0,

      title: json['title'] ?? '', // misal diganti json['nama_produk']
      description: json['description'] ?? '',
      category: json['category'] ?? '',

      price: (json['price'] ?? 0).toDouble(), // misal diganti json['harga']
      rating: (json['rating'] ?? 0).toDouble(),

      stock: json['stock'] ?? 0,
      thumbnail: json['thumbnail'] ?? '', // misal diganti json['foto']
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'thumbnail': thumbnail,
    };
  }
}
