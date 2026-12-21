import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/tagihan.dart';
import '../providers/tagihan_provider.dart';
import '../widgets/header_app_bar.dart';
import 'form_tagihan_screen.dart';

class DetailTagihanScreen extends StatelessWidget {
  final Tagihan tagihan;

  const DetailTagihanScreen({super.key, required this.tagihan});

  Widget _baris(String label, String isi) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(child: Text(isi)),
        ],
      ),
    );
  }

  // Dialog konfirmasi sebelum menghapus
  Future<void> _konfirmasiHapus(BuildContext context, Tagihan data) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus tagihan?'),
        content: Text('Tagihan "${data.nama}" akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin == true && context.mounted) {
      await context.read<TagihanProvider>().hapusTagihan(data.id!);
      if (context.mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Ambil versi terbaru dari provider, supaya ikut berubah setelah diedit
    final provider = context.watch<TagihanProvider>();
    final data = provider.daftarTagihan.firstWhere(
      (t) => t.id == tagihan.id,
      orElse: () => tagihan,
    );

    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final tanggal = DateFormat('dd/MM/yyyy').format(data.tanggalJatuhTempo);

    return Scaffold(
      appBar: const HeaderAppBar(judul: 'Detail Tagihan'),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(data.nama, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Chip(label: Text(data.sudahBayar ? 'Lunas' : 'Belum bayar')),
          ),
          const SizedBox(height: 16),
          _baris('Kategori', data.kategori),
          _baris('Nominal', rupiah.format(data.nominal)),
          _baris('Jatuh tempo', tanggal),
          _baris('Catatan', data.catatan.isEmpty ? '-' : data.catatan),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () =>
                context.read<TagihanProvider>().ubahStatusBayar(data),
            icon: Icon(data.sudahBayar ? Icons.undo : Icons.check),
            label: Text(
              data.sudahBayar ? 'Tandai belum bayar' : 'Tandai sudah bayar',
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FormTagihanScreen(tagihan: data),
                ),
              );
            },
            icon: const Icon(Icons.edit),
            label: const Text('Ubah'),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => _konfirmasiHapus(context, data),
            icon: const Icon(Icons.delete, color: Colors.red),
            label: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}