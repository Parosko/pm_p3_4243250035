import 'package:kalkulator_ip/kalkulator_ip.dart';
import 'package:test/test.dart';

void main() {
  test('bobot mengembalikan nilai sesuai huruf', () {
    expect(bobot('A'), 4);
    expect(bobot('b'), 3);
    expect(bobot('E'), 0);
    expect(() => bobot('Z'), throwsFormatException);
  });

  test('validasiSks hanya terima angka 1-6', () {
    expect(validasiSks('3'), 3);
    expect(() => validasiSks('tiga'), throwsFormatException);
    expect(() => validasiSks('0'), throwsFormatException);
    expect(() => validasiSks('7'), throwsFormatException);
  });

  test('hitungIp dan predikat bekerja dengan benar', () {
    final data = <MataKuliah>[
      (nama: 'Pemrograman Mobile', sks: 3, nilai: 'A', bobot: 4),
      (nama: 'Statistika', sks: 2, nilai: 'B', bobot: 3),
      (nama: 'Etika Profesi', sks: 2, nilai: 'D', bobot: 1),
    ];
    final ip = hitungIp(data);
    expect(ip, closeTo(2.86, 0.01));
    expect(predikat(ip), 'Memuaskan');
  });
}
