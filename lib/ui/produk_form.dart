import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();

  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();
  final _kategoriProdukTextboxController = TextEditingController();
  final _stokProdukTextboxController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Produk')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _textboxKodeProduk(),
              _textboxNamaProduk(),
              _textboxKategoriProduk(),
              _textboxHargaProduk(),
              _textboxStokProduk(),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _tombolSimpan(),
                  _tombolReset(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textboxKodeProduk() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Kode Produk"),
      controller: _kodeProdukTextboxController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Kode Produk tidak boleh kosong!";
        }
        return null;
      },
    );
  }

  Widget _textboxNamaProduk() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukTextboxController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Nama Produk tidak boleh kosong!";
        }
        return null;
      },
    );
  }

  Widget _textboxKategoriProduk() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Kategori Produk"),
      controller: _kategoriProdukTextboxController,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Kategori Produk tidak boleh kosong!";
        }
        return null;
      },
    );
  }

  Widget _textboxHargaProduk() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Harga"),
      controller: _hargaProdukTextboxController,
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Harga Produk tidak boleh kosong!";
        }
        if (int.tryParse(value) == null) {
          return "Harga Produk harus berupa angka yang valid!";
        }
        return null;
      },
    );
  }

  Widget _textboxStokProduk() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Stok Produk"),
      controller: _stokProdukTextboxController,
      keyboardType:
          TextInputType.number,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Stok Produk tidak boleh kosong!";
        }
        if (int.tryParse(value) == null) {
          return "Stok Produk harus berupa angka!";
        }
        return null;
      },
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          String kodeProduk = _kodeProdukTextboxController.text;
          String namaProduk = _namaProdukTextboxController.text;
          int harga = int.parse(_hargaProdukTextboxController.text);
          String kategoriProduk = _kategoriProdukTextboxController.text;
          int stok = int.parse(_stokProdukTextboxController.text);

          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ProdukDetail(
                kodeProduk: kodeProduk,
                namaProduk: namaProduk,
                harga: harga,
                kategoriProduk: kategoriProduk,
                stok: stok,
              ),
            ),
          );
        }
      },
      child: const Text("Simpan"),
    );
  }

  Widget _tombolReset() {
    return OutlinedButton(
      onPressed: () {
        _formKey.currentState!.reset();

        _kodeProdukTextboxController.clear();
        _namaProdukTextboxController.clear();
        _hargaProdukTextboxController.clear();
        _kategoriProdukTextboxController.clear();
        _stokProdukTextboxController.clear();
      },
      child: const Text("Reset"),
    );
  }
}
