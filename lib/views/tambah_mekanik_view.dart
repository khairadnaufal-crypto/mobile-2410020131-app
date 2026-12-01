import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mekanik_controller.dart';
import '../models/mekanik.dart';

class TambahMekanikView extends StatelessWidget {
  final MekanikController controller = Get.find<MekanikController>();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController idController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController tglLahirController = TextEditingController();
  final TextEditingController tempatLahirController = TextEditingController();
  final TextEditingController noTlpnController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController statusJobController = TextEditingController(text: 'Ready');
  final TextEditingController statusMecanicController = TextEditingController(text: 'Aktif');
  final TextEditingController createdByController = TextEditingController(text: 'admin');

  TambahMekanikView({super.key});

  String? _wajibDiisi(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label wajib diisi';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Mekanik'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: idController,
                decoration: const InputDecoration(
                  labelText: 'ID Mekanik (contoh: MHC004)',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'ID Mekanik'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mekanik',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Nama Mekanik'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: alamatController,
                decoration: const InputDecoration(
                  labelText: 'Alamat',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Alamat'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: tempatLahirController,
                decoration: const InputDecoration(
                  labelText: 'Tempat Lahir',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Tempat Lahir'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: tglLahirController,
                decoration: const InputDecoration(
                  labelText: 'Tanggal Lahir (YYYY-MM-DD)',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Tanggal Lahir'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: noTlpnController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'No. Telepon',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'No. Telepon'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Email'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: statusJobController,
                decoration: const InputDecoration(
                  labelText: 'Status Job (Ready / Busy)',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Status Job'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: statusMecanicController,
                decoration: const InputDecoration(
                  labelText: 'Status Mekanik (Aktif / Nonaktif)',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Status Mekanik'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: createdByController,
                decoration: const InputDecoration(
                  labelText: 'Created By',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Created By'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final mekanikBaru = Mekanik(
                        idMecanic: idController.text.trim(),
                        namaMecanic: namaController.text.trim(),
                        alamatMecanic: alamatController.text.trim(),
                        tgllahirMecanic: tglLahirController.text.trim(),
                        tempattgllahirMecanic: tempatLahirController.text.trim(),
                        noTlpn: noTlpnController.text.trim(),
                        emailMecanic: emailController.text.trim(),
                        statusJob: statusJobController.text.trim(),
                        statusMecanic: statusMecanicController.text.trim(),
                        createdBy: createdByController.text.trim(),
                        updatedBy: createdByController.text.trim(),
                      );

                      final berhasil = await controller.simpan(mekanikBaru);
                      if (berhasil) {
                        Get.back();
                      }
                    }
                  },
                  child: const Text('Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}