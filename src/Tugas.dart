import 'dart:io';

class Dosen {
  String nama;
  String nip;

  Dosen({required this.nama, required this.nip});
}

class Mahasiswa {
  String nama;
  String npm;
  String jurusan;
  String kelas;
  String angkatan;
  Dosen pa;

  Mahasiswa({
    required this.nama,
    required this.npm,
    required this.jurusan,
    required this.kelas,
    required this.angkatan,
    required this.pa,
  });
}

List<Dosen> daftarDosen = [];
List<Mahasiswa> daftarMahasiswa = [];

void main() {
  while (true) {
    print('\n===== SISTEM AKADEMIK =====');
    print('1. Tambah Dosen');
    print('2. Tambah Mahasiswa');
    print('3. Cari Mahasiswa');
    print('4. Tampilkan Semua Mahasiswa');
    print('5. Tampilkan Semua Dosen');
    print('0. Keluar');
    stdout.write('Pilih menu: ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahDosen();
        break;
      case '2':
        tambahMahasiswa();
        break;
      case '3':
        cariMahasiswa();
        break;
      case '4':
        tampilkanMahasiswa();
        break;
      case '5':
        tampilkanDosen();
        break;
      case '0':
        print('Keluar dari program.');
        exit(0);
      default:
        print('Pilihan tidak valid.');
    }
  }
}

void tambahDosen() {
  stdout.write('Masukkan nama dosen: ');
  String? nama = stdin.readLineSync();
  stdout.write('Masukkan NIP dosen: ');
  String? nip = stdin.readLineSync();

  if (nama != null && nip != null && nama.isNotEmpty && nip.isNotEmpty) {
    daftarDosen.add(Dosen(nama: nama, nip: nip));
    print(' Dosen berhasil ditambahkan.');
  } else {
    print(' Data dosen tidak valid.');
  }
}

void tambahMahasiswa() {
  if (daftarDosen.isEmpty) {
    print(' Tambah dosen terlebih dahulu sebelum menambah mahasiswa.');
    return;
  }

  stdout.write('Masukkan nama mahasiswa: ');
  String? nama = stdin.readLineSync();
  stdout.write('Masukkan NPM: ');
  String? npm = stdin.readLineSync();
  stdout.write('Masukkan jurusan: ');
  String? jurusan = stdin.readLineSync();
  stdout.write('Masukkan kelas: ');
  String? kelas = stdin.readLineSync();
  stdout.write('Masukkan angkatan: ');
  String? angkatan = stdin.readLineSync();

  if ([
    nama,
    npm,
    jurusan,
    kelas,
    angkatan,
  ].any((e) => e == null || e!.isEmpty)) {
    print(' Data mahasiswa tidak lengkap.');
    return;
  }

  print('\nPilih Dosen PA:');
  for (int i = 0; i < daftarDosen.length; i++) {
    print('${i + 1}. ${daftarDosen[i].nama} (${daftarDosen[i].nip})');
  }

  stdout.write('Masukkan nomor pilihan dosen PA: ');
  String? pilihanDosenStr = stdin.readLineSync();
  int? index = int.tryParse(pilihanDosenStr ?? '');

  if (index == null || index < 1 || index > daftarDosen.length) {
    print(' Pilihan dosen tidak valid.');
    return;
  }

  Dosen dosenPA = daftarDosen[index - 1];

  Mahasiswa mhs = Mahasiswa(
    nama: nama!,
    npm: npm!,
    jurusan: jurusan!,
    kelas: kelas!,
    angkatan: angkatan!,
    pa: dosenPA,
  );

  daftarMahasiswa.add(mhs);
  print(' Mahasiswa berhasil ditambahkan.');
}

void cariMahasiswa() {
  stdout.write('Masukkan nama atau NPM yang dicari: ');
  String? keyword = stdin.readLineSync();

  if (keyword == null || keyword.isEmpty) {
    print(' Input tidak boleh kosong.');
    return;
  }

  List<Mahasiswa> hasil = daftarMahasiswa
      .where(
        (mhs) =>
            mhs.nama.toLowerCase().contains(keyword.toLowerCase()) ||
            mhs.npm.toLowerCase().contains(keyword.toLowerCase()),
      )
      .toList();

  if (hasil.isEmpty) {
    print(' Mahasiswa tidak ditemukan.');
  } else {
    print('\n Hasil Pencarian Mahasiswa:');
    for (var mhs in hasil) {
      print('Nama     : ${mhs.nama} ');
      print('NPM      : ${mhs.npm} ');
      print('Jurusan  : ${mhs.jurusan}');
      print('Kelas    : ${mhs.kelas}');
      print('Angkatan : ${mhs.angkatan}');
      print('Dosen PA : ${mhs.pa.nama}');
    }
  }
}

void tampilkanMahasiswa() {
  if (daftarMahasiswa.isEmpty) {
    print(' Belum ada data mahasiswa.');
    return;
  }

  print('\n Daftar Mahasiswa:');
  for (var mhs in daftarMahasiswa) {
    print(
      '- ${mhs.nama} | NPM: ${mhs.npm} | Jurusan: ${mhs.jurusan} | Kelas: ${mhs.kelas} | Angkatan: ${mhs.angkatan} | Dosen PA: ${mhs.pa.nama}',
    );
  }
}

void tampilkanDosen() {
  if (daftarDosen.isEmpty) {
    print(' Belum ada data dosen.');
    return;
  }

  print('\n Daftar Dosen:');
  for (var dosen in daftarDosen) {
    print('- ${dosen.nama} | NIP: ${dosen.nip}');
  }
}
