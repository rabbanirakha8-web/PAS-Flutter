import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:pas_flutter/pages/login_page.dart';

class TransactionController extends GetxController{
TextEditingController jumlahController = TextEditingController();

late String nama;
late String deskripsi;
late String imageUrl;
late int harga;

final double taxRate = 0.05;
final double hasil = 0.0;

var jumlah = 0.obs;
  var subtotal = 0.obs;
  var pajak = 0.0.obs;
  var persenDiskon = 0.obs;
  var diskon = 0.0.obs;
  var totalAkhir = 0.0.obs;
  var isCalculated = false.obs;

@override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    nama = arguments['nama'];
    imageUrl = arguments['gambar'];
    harga = arguments['harga'];
    deskripsi = arguments['deskripsi'];
     
  }
  void hitungSubtotal() {
    
    int qty = int.tryParse(jumlahController.text) ?? 0;

    if (qty <= 0) {
      Get.snackbar(
        "Peringatan",
        "Masukkan jumlah pembelian minimal 1",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    jumlah.value = qty;
    subtotal.value = harga * qty;
    pajak.value = subtotal.value * taxRate;
    double totalSetelahPajak = subtotal.value + pajak.value;

  
    if (totalSetelahPajak > 1000000) {
      persenDiskon.value = 4;
    } else if (totalSetelahPajak >= 760000) {
      persenDiskon.value = 3;
    } else if (totalSetelahPajak >= 500000) {
      persenDiskon.value = 2;
    } else {
      persenDiskon.value = 0;
    }

    diskon.value = totalSetelahPajak * (persenDiskon.value / 100);
    totalAkhir.value = totalSetelahPajak - diskon.value;

    isCalculated.value = true;
  }

  @override
  void onClose() {
    jumlahController.dispose();
    super.onClose();
  }



  
}