import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/tagihan.dart';
import '../providers/tagihan_provider.dart';
import '../widgets/header_app_bar.dart';

class FormTagihanScreen extends StatefulWidget {
  final Tagihan? tagihan; // null = tambah, terisi = ubah

  const FormTagihanScreen({super.key, this.tagihan});

  @override
  State<FormTagihanScreen> createState() => _FormTagihanScreenState();
}

class _FormTagihanScreenState extends State<FormTagihanScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaController;
  late final TextEditingController _nominalController;
  late final TextEditingController _tanggalController;
  late final TextEditingController _catatanController;

  static const _daftarKategori = [
    'Listrik',
    'Air',
    'Internet',
    'Kos/Sewa',
    'Pulsa/Paket Data',
    'Cicilan',
    'Lainnya',
  ];

  late String _kategori;
  DateTime? _tanggal;
  bool _sudahBayar = false;
  bool _sedangMenyimpan = false;

  bool get _modeUbah => widget.tagihan != null;

  @override
  void initState() {
    super.initState();
    final t = widget.tagihan;
    _namaController = TextEditingController(text: t?.nama ?? '');
    _nominalController =
        TextEditingController(text: t != null ? t.nominal.toString() : '');
    _catatanController = TextEditingController(text: t?.catatan ?? '');
    _tanggal = t?.tanggalJatuhTempo;
    _tanggalController = TextEditingController(text: _formatTanggal(_tanggal));
    _kategori = (t != null && _daftarKategori.contains(t.kategori))
        ? t.kategori
        : _daftarKategori.first;
    _sudahBayar = t?.sudahBayar ?? false;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nominalController.dispose();
    _tanggalController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  String _formatTanggal(DateTime? tanggal) {
    if (tanggal == null) return '';
    return DateFormat('dd/MM/yyyy').format(tanggal);
  }

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggal ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (hasil != null) {
      setState(() {
        _tanggal = hasil;
        _tanggalController.text = _formatTanggal(hasil);
      });
    }
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _sedangMenyimpan = true);
    final provider = context.read<TagihanProvider>();

    final data = Tagihan(
      id: widget.tagihan?.id,
      nama: _namaController.text.trim(),
      kategori: _kategori,
      nominal: int.parse(_nominalController.text),
      tanggalJatuhTempo: _tanggal!,
      sudahBayar: _sudahBayar,
      catatan: _catatanController.text.trim(),
    );

    try {
      if (_modeUbah) {
        await provider.ubahTagihan(data);
      } else {
        await provider.tambahTagihan(data);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _modeUbah
                ? 'Tagihan berhasil diubah'
                : 'Tagihan berhasil ditambahkan',
          ),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _sedangMenyimpan = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HeaderAppBar(
        judul: _modeUbah ? 'Ubah Tagihan' : 'Tambah Tagihan',
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama tagihan',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama tagihan wajib diisi';
                }
                if (value.trim().length < 3) {
                  return 'Nama minimal 3 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _kategori,
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              items: _daftarKategori
                  .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _kategori = value);
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nominalController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nominal (Rp)',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nominal wajib diisi';
                }
                final angka = int.tryParse(value);
                if (angka == null || angka <= 0) {
                  return 'Nominal harus lebih dari 0';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tanggalController,
              readOnly: true,
              onTap: _pilihTanggal,
              decoration: const InputDecoration(
                labelText: 'Tanggal jatuh tempo',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.calendar_today),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Tanggal jatuh tempo wajib dipilih';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _catatanController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Sudah dibayar'),
              value: _sudahBayar,
              onChanged: (value) => setState(() => _sudahBayar = value),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _sedangMenyimpan ? null : _simpan,
              child: _sedangMenyimpan
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}