import 'dart:io';

import 'package:kalkulator_ip/kalkulator_ip.dart';

void main() {
  final daftarMk = <MataKuliah>[];

  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.');

  while (true) {
    stdout.write('\nNama MK : ');
    final nama = (stdin.readLineSync() ?? '').trim();
    if (nama.isEmpty) {
      break;
    }

    try {
      stdout.write('SKS     : ');
      final inputSks = stdin.readLineSync() ?? '';
      final sks = validasiSks(inputSks);

      stdout.write('Nilai   : ');
      final inputNilai = stdin.readLineSync() ?? '';
      final nilaiHuruf = inputNilai.trim().toUpperCase();
      final nilaiBobot = bobot(nilaiHuruf);

      daftarMk.add((
        nama: nama,
        sks: sks,
        nilai: nilaiHuruf,
        bobot: nilaiBobot,
      ));
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}');
    } catch (e) {
      print('Data diabaikan: terjadi kesalahan ($e).');
    }
  }

  print('\nJumlah MK masuk: ${daftarMk.length}');
  print('IP sementara: ${hitungIp(daftarMk).toStringAsFixed(2)}');
}
