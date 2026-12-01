import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/mekanik.dart';

class MekanikController extends GetxController {
  var mekanikList = <Mekanik>[].obs;
  var isLoading = false.obs;

  // Alamat IP khusus Emulator Android Studio menuju localhost Mac
  final String apiUrl = 'http://10.0.2.2:8000/api/mekanik';

  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  @override
  void onInit() {
    super.onInit();
    tangkapData();
  }

  // 1. Ambil semua data mekanik (GET)
  Future<void> tangkapData() async {
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(apiUrl), headers: _headers);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        // Menangani jika API mengembalikan List langsung atau dibungkus {'data': [...]}
        List<dynamic> data = decoded is List ? decoded : (decoded['data'] ?? []);
        mekanikList.value =
            data.map((item) => Mekanik.fromJson(item)).toList();
      } else {
        throw Exception('Gagal mengambil data (Kode: ${response.statusCode})');
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal mengambil data mekanik: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // 2. Simpan data mekanik baru (POST)
  Future<bool> simpan(Mekanik mekanik) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: _headers,
        body: json.encode(mekanik.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final itemJson =
            (decoded is Map && decoded.containsKey('data')) ? decoded['data'] : decoded;
        mekanikList.add(Mekanik.fromJson(itemJson));
        Get.snackbar('Berhasil', 'Data mekanik berhasil ditambahkan');
        return true;
      } else if (response.statusCode == 422) {
        final errorBody = json.decode(response.body);
        Get.snackbar('Validasi Gagal', errorBody['message'] ?? 'Periksa kembali inputan Anda');
        return false;
      } else {
        throw Exception('Gagal menyimpan data (Kode: ${response.statusCode})');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan saat menyimpan: $e');
      return false;
    }
  }

  // 3. Ubah data mekanik (PUT)
  Future<bool> ubah(String id, Mekanik mekanik) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: _headers,
        body: json.encode(mekanik.toJson()),
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final itemJson =
            (decoded is Map && decoded.containsKey('data')) ? decoded['data'] : decoded;
        final index = mekanikList.indexWhere((m) => m.idMecanic == id);
        if (index != -1) {
          mekanikList[index] = Mekanik.fromJson(itemJson);
        }
        Get.snackbar('Berhasil', 'Data mekanik berhasil diperbarui');
        return true;
      } else if (response.statusCode == 422) {
        final errorBody = json.decode(response.body);
        Get.snackbar('Validasi Gagal', errorBody['message'] ?? 'Periksa kembali inputan Anda');
        return false;
      } else {
        throw Exception('Gagal mengubah data (Kode: ${response.statusCode})');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan saat mengubah: $e');
      return false;
    }
  }

  // 4. Hapus data mekanik (DELETE)
  Future<void> hapus(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('$apiUrl/$id'),
        headers: _headers,
      );

      if (response.statusCode == 204 || response.statusCode == 200) {
        mekanikList.removeWhere((m) => m.idMecanic == id);
        Get.snackbar('Berhasil', 'Data mekanik berhasil dihapus');
      } else {
        throw Exception('Gagal menghapus data (Kode: ${response.statusCode})');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan saat menghapus: $e');
    }
  }
}