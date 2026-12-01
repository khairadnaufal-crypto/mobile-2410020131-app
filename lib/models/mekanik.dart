class Mekanik {
  final String idMecanic;
  final String namaMecanic;
  final String alamatMecanic;
  final String tgllahirMecanic;
  final String tempattgllahirMecanic;
  final String noTlpn;
  final String emailMecanic;
  final String statusJob;
  final String statusMecanic;
  final String? createdBy;
  final String? updatedBy;
  final String? createdAt;
  final String? updatedAt;

  Mekanik({
    required this.idMecanic,
    required this.namaMecanic,
    required this.alamatMecanic,
    required this.tgllahirMecanic,
    required this.tempattgllahirMecanic,
    required this.noTlpn,
    required this.emailMecanic,
    required this.statusJob,
    required this.statusMecanic,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
  });

  factory Mekanik.fromJson(Map<String, dynamic> json) {
    return Mekanik(
      idMecanic: json['Id_mecanic']?.toString() ?? '',
      namaMecanic: json['Nama_mecanic']?.toString() ?? '',
      alamatMecanic: json['Alamat_mecanic']?.toString() ?? '',
      tgllahirMecanic: json['Tgllahir_mecanic']?.toString() ?? '',
      tempattgllahirMecanic: json['Tempattgllahir_mecanic']?.toString() ?? '',
      noTlpn: json['No_tlpn']?.toString() ?? '',
      emailMecanic: json['Email_mecanic']?.toString() ?? '',
      statusJob: json['Status_job']?.toString() ?? '',
      statusMecanic: json['Status_mecanic']?.toString() ?? '',
      createdBy: json['Created_by']?.toString(),
      updatedBy: json['Updated_by']?.toString(),
      createdAt: json['Created_at']?.toString(),
      updatedAt: json['Updated_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Id_mecanic': idMecanic,
      'Nama_mecanic': namaMecanic,
      'Alamat_mecanic': alamatMecanic,
      'Tgllahir_mecanic': tgllahirMecanic,
      'Tempattgllahir_mecanic': tempattgllahirMecanic,
      'No_tlpn': noTlpn,
      'Email_mecanic': emailMecanic,
      'Status_job': statusJob,
      'Status_mecanic': statusMecanic,
      'Created_by': createdBy ?? 'admin',
      'Updated_by': updatedBy ?? 'admin',
    };
  }
}