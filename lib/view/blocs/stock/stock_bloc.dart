import 'dart:async';

import 'package:adminrocket/controller/stock/add_stock.dart';
import 'package:adminrocket/controller/stock/edit_stock.dart';
import 'package:adminrocket/controller/stock/get_stocks.dart';
import 'package:adminrocket/core/app_exception/app_exception.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/model/stock/stock_hive.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

part 'stock_event.dart';
part 'stock_state.dart';
part 'stock_bloc.freezed.dart';

@injectable
class StockBloc extends Bloc<StockEvent, StockState> {
  StockBloc() : super(StockState.initial()) {
    on<StockEvent>((event, emit) async {
      await event.when(
        onAddStock: (stock) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidAddStock(stock)) {
              throw const ValidationException('Data stock tidak lengkap');
            }

            final stockId = await addStock(
              stockData: stock!,
              branchId: 'cbgIndraprasta'
            );

            final box = await Hive.openBox<StockHive>(
              'stocks',
              encryptionCipher: HiveAesCipher(await getKey())
            );
            final stockHive = box.get(stockId);
            emit(state.copyWith(
              status: StatusNow.successCreate,
              stocks: [...state.stocks, stockHive!.toStock()],
              message: 'Berasil menyimpan data'
            ));
          } on AppException catch(e) {
            e.when(
              validation: (msg) {
                emit(state.copyWith(
                  status: StatusNow.failure,
                  message: msg
                ));
              }
            );
          }
          catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal menyimpan data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menyimpan stock');
          }
        },
        onEditStock: (stock) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidEditStock(stock)) {
              throw const ValidationException('Data stock tidak lengkap');
            }

            // --- Buat map perubahan data ---
            final updates = <String, dynamic>{};

            if (stock!.name != state.stock?.name) updates['name'] = stock.name;
            if (stock.type != state.stock?.type) updates['type'] = stock.type;
            if (stock.unit != state.stock?.unit) updates['unit'] = stock.unit;
            if (stock.price != state.stock?.price) updates['price'] = stock.price;
            if (stock.qty != state.stock?.qty) updates['qty'] = stock.qty;

            // Jika tidak ada perubahan → langsung success
            if (updates.isEmpty) {
              emit(state.copyWith(
                status: StatusNow.successEdit,
                message: 'Tidak ada perubahan data'
              ));
              return;
            }

            // --- Update Firestore dulu ---
            await editStock(
              stockData: Stock(
                id: stock.id,
                name: updates['name'] ?? stock.name,
                type: updates['type'] ?? stock.type,
                unit: updates['unit'] ?? stock.unit,
                price: updates['price'] ?? stock.price,
                qty: updates['qty'] ?? stock.qty,
              ),
              branchId: 'cbgIndraprasta',
            );

            // --- Update list stocks di state ---
            final updatedStocks = state.stocks.map((h) {
              if (h.id == stock.id) {
                return h.copyWith(
                  name: updates['name'] ?? h.name,
                  type: updates['type'] ?? h.type,
                  unit: updates['unit'] ?? h.unit,
                  price: updates['price'] ?? h.price,
                  qty: updates['qty'] ?? h.qty,
                );
              }
              return h;
            }).toList();

            final updatedStock = updatedStocks.firstWhere((h) => h.id == stock.id);

            emit(state.copyWith(
              stocks: updatedStocks,
              stock: updatedStock,
              status: StatusNow.successEdit,
              message: 'Berhasil mengedit data',
            ));
          } on AppException catch(e) {
            e.when(
              validation: (msg) {
                emit(state.copyWith(
                  status: StatusNow.failure,
                  message: msg
                ));
              }
            );
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal mengedit data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit stock');
          }
        },
        onLoad: () async {
          emit(state.copyWith(status: StatusNow.loading));
          final stocks = await getStocks(branchId: 'cbgIndraprasta');

          if (stocks.isNotEmpty) {
            emit(state.copyWith(
              stocks: stocks,
              status: StatusNow.successLoad
            ));
          } else {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Mohon periksa jaringan anda'
            ));
          }
        },
        onLoadAndWait: (completer) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            final data = await getStocks(
              branchId: 'cbgIndraprasta',
              useCache: false
            );

            emit(state.copyWith(
              status: StatusNow.successLoad,
              stocks: data,
            ));

            completer.complete();  
          } catch (_) {
            emit(state.copyWith(status: StatusNow.failure));
            completer.complete();
          }
        },
        onSearchStock: (query) {
          final queryLower = query.toLowerCase();

          if (queryLower.isEmpty) {
            // query kosong → tampilkan semua
            emit(state.copyWith(searchedStocks: state.stocks));
          } else {
            final filtered = state.stocks.where((u) {
              final name = u.name?.toLowerCase() ?? '';
              return name.contains(queryLower);
            }).toList();

            emit(state.copyWith(searchedStocks: filtered));
          }
        },
        onResetStatus: () {
          emit(state.copyWith(status: StatusNow.initial));
        },
      );
    });
  }
}