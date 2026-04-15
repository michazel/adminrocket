import 'dart:async';

import 'package:adminrocket/controller/appt/add_appt.dart';
import 'package:adminrocket/controller/appt/edit_appt_slot.dart';
import 'package:adminrocket/controller/appt/edit_appt_status.dart';
import 'package:adminrocket/controller/appt/edit_payment_status.dart';
import 'package:adminrocket/core/app_exception/app_exception.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/appt/appt.dart';
import 'package:adminrocket/model/appt/appt_hive.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

part 'appointment_event.dart';
part 'appointment_state.dart';
part 'appointment_bloc.freezed.dart';

@injectable
class AppointmentBloc extends Bloc<AppointmentEvent, AppointmentState> {
  StreamSubscription? subscription;

  Future<List<Appt>> _getAppointments() async {
    final box = await Hive.openBox<ApptHive>(
      'appointments',
      encryptionCipher: HiveAesCipher(await getKey()),
    );

    /// Jika Hive sudah ada data, langsung return (lebih cepat)
    if (box.isNotEmpty) {
      return box.values.map((e) => e.toAppt()).toList();
    }

    /// Jika kosong → ambil dari Firestore
    final snapshot = await FirebaseFirestore.instance
        .collection('appointments')
        .get();

    for (final doc in snapshot.docs) {
      final appt = Appt.fromFirestore(doc.id, doc.data());
      await box.put(appt.id, ApptHive.fromAppt(appt));
    }
    return box.values.map((e) => e.toAppt()).toList();
  }

  /// Sinkronisasi *real-time* Firestore → Hive
  Stream<List<Appt>> _listenAppointments() {
    final now = DateTime.now();

    final start = DateTime(now.year, now.month, now.day - 3);
    final end = DateTime(
      now.year,
      now.month,
      now.day + 3,
      23,
      59,
      59,
    );
    final firestore = FirebaseFirestore.instance;

    return firestore.collection('appointments')
    .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
    .where('createdAt', isLessThanOrEqualTo: Timestamp.fromDate(end))
    .snapshots().asyncMap((snapshot) async {
      final box = await Hive.openBox<ApptHive>(
        'appointments',
        encryptionCipher: HiveAesCipher(await getKey()),
      );

      for (final change in snapshot.docChanges) {
        final data = change.doc.data();
        if (data == null) continue;

        final appt = Appt.fromFirestore(change.doc.id, data);
        final apptHive = ApptHive.fromAppt(appt);

        switch (change.type) {
          case DocumentChangeType.added:
          case DocumentChangeType.modified:
            await box.put(appt.id, apptHive);
            break;
          case DocumentChangeType.removed:
            await box.delete(appt.id);
            break;
        }
      }

      return box.values.map((e) => e.toAppt()).toList();
    });
  }

  AppointmentBloc() : super(AppointmentState.initial()) {
    on<AppointmentEvent>((event, emit) async {
      await event.when(
        onSlotKeysChange: (slotKeys) {
          emit(state.copyWith(  
            slotKeys: slotKeys ?? []
          ));
        },
        onSelectedDateChange: (selectedDate) {
          emit(state.copyWith(  
            selectedDate: selectedDate
          ));
        },
        onDateChange: (date) {
          emit(state.copyWith(  
            date: date
          ));
        },
        onTimeChange: (time) {
          emit(state.copyWith(  
            time: time
          ));
        },
        onIndexChange: (index) {
          emit(state.copyWith(  
            selectedIndex: index!
          ));
        },
        onSelectedUserChange: (selectedUser) {
          emit(state.copyWith(  
            selectedUser: selectedUser 
          ));
        },
        onSelectedCarChange: (selectedCar) {
          emit(state.copyWith(  
            selectedCar: selectedCar
          ));
        },
        onSelectedPaymentChange: (selectedPayment) {
          emit(state.copyWith(  
            selectedPayment: selectedPayment
          ));
        },
        onSelectedRedeem: (service) {
          emit(state.copyWith(  
            redeemService: service
          ));
        },
        onSelectedServiceChange: (service, choose) {
          final newSelected = List<Service>.from(state.selectedServices);

          if (choose == 'Radio') {
            final alreadySelected = newSelected.contains(service);

            newSelected.removeWhere((s) => s.categoryId == service!.categoryId);

            if (!alreadySelected) {
              newSelected.add(service!);
            }
          } else {
            if (newSelected.contains(service)) {
              newSelected.remove(service);
            } else {
              newSelected.add(service!);
            }
          }

          emit(state.copyWith(
            selectedServices: newSelected,
          ));
        },
        onSelectedAreaChange: (selectedArea) {
          emit(state.copyWith(  
            selectedArea: selectedArea
          ));
        },
        onRecalculateSlots: (areas, categories, schedules) {
          if(state.date != null && state.time != null && state.selectedArea != null) {
            emit(state.copyWith(status: StatusNow.loading));
            DateTime? parseSlotKeys;

            final start = DateTime(
              state.date!.year,
              state.date!.month,
              state.date!.day,
              state.time!.hour,
              state.time!.minute,
            );

            final blockedSlotKeys = getBlockedSlotKeys(state.appts);
            final slotKeys = buildSlotKeys(
              start: start, 
              services: state.selectedServices,
              areas: [
                if (state.selectedArea != null) state.selectedArea!,
                ...getMatchedAreas(
                  selectedServices: state.selectedServices,
                  categories: categories ?? [],
                  areas: areas ?? [],
                ),
              ],
              categories: categories ?? [],
              blockedSlotKeys: blockedSlotKeys,
              schedulesByDay: convertSchedules(schedules ?? []),
            );

            if(slotKeys.isNotEmpty) {
              parseSlotKeys = parseSlotDateTime(slotKeys.first);

              emit(state.copyWith(
                slotKeys: slotKeys,
                time: DateTime(1, 1, 1, parseSlotKeys.hour, parseSlotKeys.minute),
                status: StatusNow.successCreate,
              ));
            } else {
              emit(state.copyWith(
                slotKeys: ['kosong'],
                time: null,
                date: null,
                selectedArea: null,
                status: StatusNow.failure,
                message: 'Durasi layanan melebihi jam operasional atau melewati hari berikutnya'
              ));
            }
          }
        },
        onAddAppt: (appt) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            final blockedSlotKeys = getBlockedSlotKeys(state.appts);
            final hasConflict = state.slotKeys.any(blockedSlotKeys.contains);

            if (!isValidAppt(appt)) {
              throw const ValidationException('Data Pesanan tidak lengkap');
            }

            if (hasConflict) {
              throw const ValidationException(
                'Slot waktu sudah dibooking oleh pengguna lain',
              );
            }
            // 🔹 Simpan ke Firestore + Hive
            if(state.appt != appt) {
              await addAppt(
                apptData: appt!
              );

              emit(state.copyWith(
                status: StatusNow.successCreate,
                appt: appt,
                // message: result['redirect_url']
              ));
            }
            emit(state.copyWith(status: StatusNow.successCreate));
          } on AppException catch (e) {
            e.when(
              validation: (msg) {
                emit(state.copyWith(
                  status: StatusNow.failure,
                  message: msg,
                ));
              },
            );
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal menyimpan appointment, silakan coba lagi $e',
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menyimpan appointment');
          }
        },
        onCheckout: () async {
          try {
            // final result = await getMidtransToken(state.appt!);
            
            emit(state.copyWith(
              status: StatusNow.successCreate,
              // message: result['redirect_url']
            ));
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: e.toString()
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal checkout');
          }
        },
        onEditApptSlot: (apptId, slotKeys) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (state.date == null || state.time == null) {
              emit(state.copyWith(
                status: StatusNow.failure,
                message: 'Tanggal dan waktu tidak boleh kosong',
              ));
              return;
            }

            await editApptSlot(
              apptId: apptId!,
              slotKeys: slotKeys!,
            );

            // ambil lagi dari Hive biar sinkron
            final box = await Hive.openBox<ApptHive>(
              'appointments',
              encryptionCipher: HiveAesCipher(await getKey()),
            );
            final updatedAppt = box.get(apptId)?.toAppt();

            if (updatedAppt != null) {
              final newAppts = state.appts
                  .map((a) => a.id == apptId ? updatedAppt : a)
                  .toList();

              emit(state.copyWith(
                status: StatusNow.successEdit,
                appts: newAppts,
                message: 'Jadwal berhasil diperbarui',
              ));
            }
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal memperbarui jadwal: $e',
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal memperbarui jadwal slot');
          }
        },
        onFinished: (apptId) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            await editApptStatus(
              apptId: apptId!,
            );

            // ambil lagi dari Hive agar sinkron dengan state
            final box = await Hive.openBox<ApptHive>(
              'appointments',
              encryptionCipher: HiveAesCipher(await getKey()),
            );
            final updatedAppt = box.get(apptId)?.toAppt();

            if (updatedAppt != null) {
              final newAppts = state.appts
                  .map((a) => a.id == apptId ? updatedAppt : a)
                  .toList();

              emit(state.copyWith(
                status: StatusNow.successEdit,
                appts: newAppts,
                message: 'Berhasil membatalkan pesanan',
              ));
            } else {
              emit(state.copyWith(
                status: StatusNow.failure,
                message: 'Appt tidak ditemukan di database',
              ));
            }
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal memperbarui status: $e',
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal memperbarui status');
          }
        },
        onPaymentDone: (apptId) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            await editPaymentStatus(
              apptId: apptId!,
              paymentMethod: state.selectedPayment!,
              dateTime: DateTime(  
                state.date!.year,
                state.date!.month,
                state.date!.day,
                state.time!.hour,
                state.time!.minute
              )
            );

            // ambil lagi dari Hive agar sinkron dengan state
            final box = await Hive.openBox<ApptHive>(
              'appointments',
              encryptionCipher: HiveAesCipher(await getKey()),
            );
            final updatedAppt = box.get(apptId)?.toAppt();

            if (updatedAppt != null) {
              final newAppts = state.appts
                  .map((a) => a.id == apptId ? updatedAppt : a)
                  .toList();

              emit(state.copyWith(
                status: StatusNow.successEdit,
                appts: newAppts,
                message: 'Berhasil membatalkan pesanan',
              ));
            } else {
              emit(state.copyWith(
                status: StatusNow.failure,
                message: 'Appt tidak ditemukan di database',
              ));
            }
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal memperbarui status: $e',
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal memperbarui status');
          }
        },
        onStarted: () async {
          emit(state.copyWith(status: StatusNow.loading));
          final key = await getKey();

          Box<ApptHive> box;
          try {
            if (!Hive.isBoxOpen('appointments')) {
              box = await Hive.openBox<ApptHive>(
                'appointments',
                encryptionCipher: HiveAesCipher(key),
              );
            } else {
              box = Hive.box<ApptHive>('appointments');
            }
          } catch (e) {
            // Jika box corrupt → reset dan buka ulang
            await Hive.deleteBoxFromDisk('appointments');
            box = await Hive.openBox<ApptHive>(
              'appointments',
              encryptionCipher: HiveAesCipher(key),
            );
          }

          try {
            final appts = await _getAppointments();

            emit(state.copyWith(
              status: StatusNow.successLoad,
              appts: appts,
            ));

            subscription?.cancel();
            subscription = _listenAppointments().listen((updated) {
              add(AppointmentEvent.onUpdated(appts: updated));
            });
          } catch (_) {
            final fallback = box.values.map((e) => e.toAppt()).toList();
            emit(state.copyWith(
              status: StatusNow.failure,
              appts: fallback,
              message: 'Mohon periksa jaringan anda'
            ));
          }
        },
        onUpdated: (appts) {
          emit(state.copyWith(
            status: StatusNow.successLoad, 
            appts: appts ?? [],
          ));
        },
        onSearchUser: (query, users) {
          final queryLower = query.toLowerCase();

          final filtered = users.where((u) {
            final name = u.name?.toLowerCase() ?? '';
            return queryLower.isNotEmpty && name.contains(queryLower);
          }).toList();

          emit(state.copyWith(searchedUsers: filtered));
        },
        onSearchCar: (query, cars) {
          final queryUpper = query.toUpperCase();
          final allCars = cars;

          final filtered = allCars.where((c) {
            final name = c.plate?.toUpperCase() ?? '';
            return queryUpper.isNotEmpty && name.contains(queryUpper);
          }).toList();

          emit(state.copyWith(searchedCars: filtered));
        },
        onResetForm: () {
          emit(state.copyWith(  
            selectedArea: null,
            selectedCar: null,
            selectedIndex: 0,
            selectedPayment: null,
            selectedServices: [],
            selectedUser: null,
            searchedUsers: [],
            date: null,
            time: null
          ));
        },
        onResetStatus: () {
          emit(state.copyWith(status: StatusNow.initial));
        },
        onResetSelectedData: () {
          emit(state.copyWith(  
            selectedUser: null,
            selectedCar: null,
            searchedUsers: [],
            searchedCars: []
          ));
        }
      );
    });
  }

  @override
  Future<void> close() {
    // Penting! Batalkan semua stream saat bloc ditutup
    subscription?.cancel();

    return super.close();
  }
}
