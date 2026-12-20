import 'package:flutter/foundation.dart';
import '../models/tagihan.dart';
import '../services/database_service.dart';

class TagihanProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  List<Tagihan> _daftarTagihan = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Tagihan> get daftarTagihan => _daftarTagihan;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Ringkasan untuk beranda
  List<Tagihan> get belumBayar =>
      _daftarTagihan.where((t) => !t.sudahBayar).toList();

  int get totalBelumBayar =>
      belumBayar.fold(0, (jumlah, t) => jumlah + t.nominal);

  // READ
  Future<void> muatTagihan() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _daftarTagihan = await _db.ambilSemuaTagihan();
    } catch (e) {
      _errorMessage = 'Gagal memuat data: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  // CREATE
  Future<void> tambahTagihan(Tagihan tagihan) async {
    await _db.tambahTagihan(tagihan);
    await muatTagihan();
  }

  // UPDATE
  Future<void> ubahTagihan(Tagihan tagihan) async {
    await _db.ubahTagihan(tagihan);
    await muatTagihan();
  }
  
  // UPDATE status lunas / belum bayar
  Future<void> ubahStatusBayar(Tagihan t) async {
    await ubahTagihan(
      Tagihan(
        id: t.id,
        nama: t.nama,
        kategori: t.kategori,
        nominal: t.nominal,
        tanggalJatuhTempo: t.tanggalJatuhTempo,
        sudahBayar: !t.sudahBayar,
        catatan: t.catatan,
      ),
    );
  }
  // DELETE
  Future<void> hapusTagihan(int id) async {
    await _db.hapusTagihan(id);
    await muatTagihan();
  }
}