import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/model/stock/stock_hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

Future<List<Stock>> getStocks({
  required String branchId,
  final bool useCache = true
}) async {
  const metaBoxName = 'meta';
  const boxName = 'stocks';

  Box metaBox;
  Box<StockHive> box;

  // --- Safe open meta box ---
  try {
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(metaBoxName);
    metaBox = await Hive.openBox(
      metaBoxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Safe open stock box ---
  try {
    box = await Hive.openBox<StockHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  } catch (_) {
    await Hive.deleteBoxFromDisk(boxName);
    box = await Hive.openBox<StockHive>(
      boxName,
      encryptionCipher: HiveAesCipher(await getKey()),
    );
  }

  // --- Check cache expiry (8 jam) ---
  final now = DateTime.now();
  final lastFetchRaw = metaBox.get('lastFetch_stocks');
  final lastFetch = lastFetchRaw != null ? DateTime.parse(lastFetchRaw) : null;
  final isExpired = lastFetch == null || now.difference(lastFetch).inHours >= 8;

  // --- Ambil data dari cache terlebih dahulu ---
  final cached = box.values.map((h) => h.toStock()).toList();

  if (useCache && cached.isNotEmpty && !isExpired) {
    return cached;
  }

  final firestore = FirebaseFirestore.instance;

  try {
    // --- Fetch Firestore ---
    Query<Map<String, dynamic>> query = firestore
      .collection('branches')
      .doc(branchId)
      .collection('stocks');

    if (lastFetch != null) {
      query = query.where('updatedAt', isGreaterThan: lastFetch);
    }

    // --- Step 3: Eksekusi query ---
    final snapshot = await query.get();
    List<Stock> fresh = [];

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final deletedAt = data['deletedAt'] as Timestamp?;

      // 👉 JIKA DATA DI-DELETE
      if (deletedAt != null) {
        await box.delete(doc.id); // hapus dari Hive
        continue;
      }

      final stock = Stock(
        id: doc.id,
        name: data['name'] as String?,
        price: data['price'] as int?,
        qty: data['qty'] as int?,
        type: data['type'] as String?,
        unit: data['unit'] as String?,
        createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (data['updatedAt'] as Timestamp?)?.toDate(),
      );

      fresh.add(stock);

      final existing = box.get(doc.id);
      if (existing == null || existing.toStock() != stock) {
        await box.put(doc.id, StockHive.fromStock(stock));
      }
    }

    // Update timestamp
    await metaBox.put('lastFetch_stocks', DateTime.now().toIso8601String());

    return box.values.map((h) => h.toStock()).toList();

  } catch (_) {
    // --- Offline fallback ---
    return cached;
  }
}
