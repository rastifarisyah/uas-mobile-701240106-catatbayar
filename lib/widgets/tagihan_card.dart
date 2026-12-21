import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/tagihan.dart';

class TagihanCard extends StatelessWidget {
  final Tagihan tagihan;
  final VoidCallback? onTap;

  const TagihanCard({super.key, required this.tagihan, this.onTap});

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final tanggal = DateFormat('dd/MM/yyyy').format(tagihan.tanggalJatuhTempo);

    // Terlambat = belum bayar dan tanggal jatuh tempo sudah lewat
    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final terlambat =
        !tagihan.sudahBayar && tagihan.tanggalJatuhTempo.isBefore(hariIni);

    String status;
    Color? warnaStatus;
    if (tagihan.sudahBayar) {
      status = 'Lunas';
    } else if (terlambat) {
      status = 'Terlambat';
      warnaStatus = Colors.red;
    } else {
      status = 'Belum bayar';
    }

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: terlambat ? Colors.red.shade100 : null,
          child: Icon(
            tagihan.sudahBayar ? Icons.check : Icons.receipt_long,
            color: terlambat ? Colors.red : null,
          ),
        ),
        title: Text(tagihan.nama),
        subtitle: Text('${tagihan.kategori} • Jatuh tempo $tanggal'),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              rupiah.format(tagihan.nominal),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              status,
              style: TextStyle(
                color: warnaStatus,
                fontWeight: terlambat ? FontWeight.bold : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}