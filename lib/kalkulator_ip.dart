typedef MataKuliah = ({String nama, int sks, String nilai, int bobot});

int validasiSks(String teksSks) {
  final sks = int.tryParse(teksSks.trim());
  if (sks == null || sks < 1 || sks > 6) {
    throw FormatException('SKS harus berupa angka 1-6, bukan "$teksSks".');
  }
  return sks;
}

int bobot(String huruf) {
  // samain huruf besar semua biar ga ribet
  final nilai = huruf.trim().toUpperCase();
  switch (nilai) {
    case 'A':
      return 4;
    case 'B':
      return 3;
    case 'C':
      return 2;
    case 'D':
      return 1;
    case 'E':
      return 0;
    default:
      throw FormatException('Nilai huruf harus A, B, C, D, atau E, bukan "$huruf".');
  }
}

double hitungIp(List<MataKuliah> data) {
  if (data.isEmpty) return 0.0;

  final totalSks = data.fold<int>(0, (sum, mk) => sum + mk.sks);
  if (totalSks == 0) return 0.0;

  final totalNilai = data.fold<int>(0, (sum, mk) => sum + (mk.sks * mk.bobot));
  return totalNilai / totalSks;
}

String predikat(double ip) {
  if (ip >= 3.51) return 'Dengan Pujian';
  if (ip >= 3.01) return 'Sangat Memuaskan';
  if (ip >= 2.76) return 'Memuaskan';
  if (ip >= 2.00) return 'Cukup';
  return 'Kurang';
}
