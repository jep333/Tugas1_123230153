//Soal 1: Buat project flutter, upload di git, url git dimasukkan disini: https://github.com/jep333/Tugas1_123230153.git

//Soal 2
//2.1 Buat object dari class Asset dengan nama MainChar, dengan value constructor (nama kalian, 'Human', nim kalian)

//2.2 Cetak MainChar.name dan MainChar.type

//2.3 Panggil function untuk mendapatkan value dari size

//2.4 Buat operasi matematika dari value size di MainChar, kurangi dengan angka 11

//2.5 Panggil function handleBos, dengan value parameter diisi dengan (namaDosenWali, nimGenap == true nimGanjil == false)

import 'package:flutter/material.dart';
import 'asset.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    Asset MainChar = Asset(
      "Narindera Jati Panuntun",
      "Human",
      123230153,
    );

    int sizeValue = MainChar.getSize();
    int hasil = sizeValue - 11;
    bool nimGenap = false;

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Tugas 1 Flutter"),
        ),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Nama: ${MainChar.name}"),
              Text("Type: ${MainChar.type}"),
              Text("Size: $sizeValue"),
              Text("Size - 11: $hasil"),
              SizedBox(height: 20),
              Text(MainChar.handleBos("Pak Simon Pulung", nimGenap)),
            ],
          ),
        ),
      ),
    );
  }
}
