import 'package:get/get.dart';
import 'package:pas_flutter/models/produk_model.dart';

class ListProdukController extends GetxController {

RxList<ProdukModel> initialData = [
ProdukModel(
  nama: "Nasgor Special",
  deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi,ayam suwir, dan kerupuk",
  imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaewAFj9KWHPrFFMAM53z7VRoVSQpequc6hSXnQn3UNA&s=10",
  harga: 25000,


),
ProdukModel(
  nama: "Ayam Bakar Madu",
  deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambalterasi dan lalapan.",
  imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRns5qVhKhuxWfKhquc85Txcc24OWl-TIFCIZy9zd26pQ&s=10",
  harga: 30000,


),
ProdukModel(
  nama: "Sate Ayam Madura",
  deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
  imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR699KigU3vVjR0dnm_N7aqsylxAwLko8goqjayJ73LEQ&s=10",
  harga: 28000,


),
ProdukModel(
  nama: "Mie Ayam Bakso ",
  deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
  imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1u54N5Ri2R4SPlwvB7LcFW7Agoy09YcpgqTBbCcUXJw&s=10",
  harga: 20000,


),
ProdukModel(
  nama: "Es Teh Manis Jumbo  ",
  deskripsi: " Minuman teh melati segar dengan gula asli dan es batu kristal.",
  imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRR4Q8kMzMM9qoi-3WNhHbozGfSyXaal0aknxL44mTOMg&s=10",
  harga: 8000,


),


].obs;

var listProduk = <ProdukModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    listProduk.assignAll(initialData);
  }

  
  Future<void> refreshData() async {
    await Future.delayed(const Duration(seconds: 1));
    listProduk.assignAll(initialData);
  }
  

}