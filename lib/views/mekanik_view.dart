import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mekanik_controller.dart';
import '../models/mekanik.dart';
import 'tambah_mekanik_view.dart';
import 'edit_mekanik_view.dart';

class MekanikView extends StatelessWidget {
  final MekanikController controller = Get.put(MekanikController());

  MekanikView({super.key});

  void _konfirmasiHapus(BuildContext context, Mekanik mekanik) {
    Get.defaultDialog(
      title: 'Konfirmasi Hapus',
      middleText: 'Yakin hapus data mekanik "${mekanik.namaMecanic}" (${mekanik.idMecanic})?',
      textConfirm: 'Ya, Hapus',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () {
        Get.back(); // Tutup dialog
        controller.hapus(mekanik.idMecanic);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mekanik'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.mekanikList.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.tangkapData,
            child: ListView(
              children: const [
                SizedBox(height: 250),
                Center(
                  child: Text(
                    'Tidak ada data mekanik',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.tangkapData,
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 80),
            itemCount: controller.mekanikList.length,
            itemBuilder: (context, index) {
              final mekanik = controller.mekanikList[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.blue.shade100,
                        child: Text(
                          mekanik.namaMecanic.isNotEmpty
                              ? mekanik.namaMecanic[0].toUpperCase()
                              : 'M',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              mekanik.namaMecanic,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('ID: ${mekanik.idMecanic}'),
                            Text('Telp: ${mekanik.noTlpn}'),
                            Text('Email: ${mekanik.emailMecanic}'),
                            const SizedBox(height: 4),
                            Text(
                              'Job: ${mekanik.statusJob} | Status: ${mekanik.statusMecanic}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: mekanik.statusJob == 'Ready'
                                    ? Colors.green.shade700
                                    : Colors.orange.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            tooltip: 'Ubah Data',
                            onPressed: () {
                              Get.to(() => EditMekanikView(mekanik: mekanik));
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            tooltip: 'Hapus Data',
                            onPressed: () {
                              _konfirmasiHapus(context, mekanik);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => TambahMekanikView());
        },
        tooltip: 'Tambah Mekanik',
        child: const Icon(Icons.add),
      ),
    );
  }
}