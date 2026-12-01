import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mekanik_controller.dart';
import '../models/mekanik.dart';

class EditMekanikView extends StatefulWidget {
  final Mekanik mekanik;

  const EditMekanikView({super.key, required this.mekanik});

  @override
  State<EditMekanikView> createState() => _EditMekanikViewState();
}

class _EditMekanikViewState extends State<EditMekanikView> {
  final MekanikController controller = Get.find<MekanikController>();
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController idController;
  late final TextEditingController namaController;
  late final TextEditingController alamatController;
  late final TextEditingController tglLahirController;
  late final TextEditingController tempatLahirController;
  late final TextEditingController noTlpnController;
  late final TextEditingController emailController;
  late final TextEditingController statusJobController;
  late final TextEditingController statusMecanicController;
  late final TextEditingController updatedByController;

  @override
  void initState() {
    super.initState();
    idController = TextEditingController(text: widget.mekanik.idMecanic);
    namaController = TextEditingController(text: widget.mekanik.namaMecanic);
    alamatController = TextEditingController(text: widget.mekanik.alamatMecanic);
    tglLahirController = TextEditingController(text: widget.mekanik.tgllahirMecanic);
    tempatLahirController = TextEditingController(text: widget.mekanik.tempattgllahirMecanic);
    noTlpnController = TextEditingController(text: widget.mekanik.noTlpn);
    emailController = TextEditingController(text: widget.mekanik.emailMecanic);
    statusJobController = TextEditingController(text: widget.mekanik.statusJob);
    statusMecanicController = TextEditingController(text: widget.mekanik.statusMecanic);
    updatedByController = TextEditingController(text: widget.mekanik.updatedBy ?? 'admin');
  }

  @override
  void dispose() {
    idController.dispose();
    namaController.dispose();
    alamatController.dispose();
    tglLahirController.dispose();
    tempatLahirController.dispose();
    noTlpnController.dispose();
    emailController.dispose();
    statusJobController.dispose();
    statusMecanicController.dispose();
    updatedByController.dispose();
    super.dispose();
  }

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
        title: const Text('Edit Mekanik'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: idController,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'ID Mekanik (Tidak dapat diubah)',
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                ),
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
                controller: updatedByController,
                decoration: const InputDecoration(
                  labelText: 'Updated By',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => _wajibDiisi(val, 'Updated By'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final mekanikDiperbarui = Mekanik(
                        idMecanic: widget.mekanik.idMecanic,
                        namaMecanic: namaController.text.trim(),
                        alamatMecanic: alamatController.text.trim(),
                        tgllahirMecanic: tglLahirController.text.trim(),
                        tempattgllahirMecanic: tempatLahirController.text.trim(),
                        noTlpn: noTlpnController.text.trim(),
                        emailMecanic: emailController.text.trim(),
                        statusJob: statusJobController.text.trim(),
                        statusMecanic: statusMecanicController.text.trim(),
                        createdBy: widget.mekanik.createdBy,
                        updatedBy: updatedByController.text.trim(),
                      );

                      final berhasil = await controller.ubah(
                        widget.mekanik.idMecanic,
                        mekanikDiperbarui,
                      );
                      if (berhasil) {
                        Get.back();
                      }
                    }
                  },
                  child: const Text('Simpan Perubahan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}