import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/product_model.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var productList = <Product>[].obs;

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);

      // =======================================================
      // 1. PAS RESPONSI, GANTI LINK URL API NISRINA DI SINI:
      // =======================================================
      var response = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        List products = [];

        // =======================================================
        // 2. AKTIFKAN SALAH SATU SKENARIO DI BAWAH (HAPUS TANDA //)
        // =======================================================

        // --- SKENARIO A (Default Latres) ---
        // Jika list data dibungkus objek (Contoh: { "products": [...] } atau { "data": [...] })
        products = jsonData['products'] as List;

        // --- SKENARIO B ---
        // Jika di browser datanya LANGSUNG kurung siku [ {"id":1}, ... ] tanpa nama pembungkus
        // products = jsonData as List;

        // --- SKENARIO C ---
        // Jika datanya masuk dalam tingkatan status (Contoh: { "result": { "data": [...] } })
        // products = jsonData['result']['data'] as List;

        productList.value = products.map((e) => Product.fromJson(e)).toList();
      }
    } catch (e) {
      Get.snackbar("Error API Nisrina", "Gagal membaca struktur JSON baru: $e");
    } finally {
      isLoading(false);
    }
  }
}
