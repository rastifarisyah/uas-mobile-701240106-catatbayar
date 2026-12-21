import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/tagihan.dart';
import '../theme/app_colors.dart';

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

    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final terlambat =
        !tagihan.sudahBayar && tagihan.tanggalJatuhTempo.isBefore(hariIni);

    String status;
    Color warna;
    Color latar;
    IconData ikon;

    if (tagihan.sudahBayar) {
      status = 'Lunas';
      warna = AppColors.tealGelap;
      latar = AppColors.tealMuda;
      ikon = Icons.check_circle;
    } else if (terlambat) {
      status = 'Terlambat';
      warna = const Color(0xFFB71C1C);
      latar = const Color(0xFFFFCDD2);
      ikon = Icons.warning_amber_rounded;
    } else {
      status = 'Belum bayar';
      warna = AppColors.cokelatTua;
      latar = AppColors.amber;
      ikon = Icons.receipt_long;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.kartuKuning,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cokelatTua, width: 1.8),
        boxShadow: const [
          BoxShadow(
            color: AppColors.bayanganCokelat,
            blurRadius: 0,
            offset: Offset(3, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: latar,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.cokelatTua, width: 1.4),
                  ),
                  child: Icon(ikon, color: warna),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tagihan.nama,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: AppColors.cokelatTua,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${tagihan.kategori} • $tanggal',
                        style: TextStyle(
                          color: AppColors.cokelatTua.withValues(alpha: 0.75),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      rupiah.format(tagihan.nominal),
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.cokelatTua,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: latar,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.cokelatTua,
                          width: 1.1,
                        ),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: warna,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}