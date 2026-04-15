import 'dart:async';

import 'package:adminrocket/controller/auth/register_user.dart';
import 'package:adminrocket/controller/auth/update_new_user.dart';
import 'package:adminrocket/controller/getter/get_all_cars.dart';
import 'package:adminrocket/controller/holiday/add_holiday.dart';
import 'package:adminrocket/controller/holiday/delete_holiday.dart';
import 'package:adminrocket/controller/holiday/edit_holiday.dart';
import 'package:adminrocket/controller/profile/add_car.dart';
import 'package:adminrocket/controller/profile/edit_profile.dart';
import 'package:adminrocket/controller/schedule/edit_schedule.dart';
import 'package:adminrocket/controller/shop/edit_shop.dart';
import 'package:adminrocket/controller/holiday/get_holiday.dart';
import 'package:adminrocket/controller/profile/get_profile.dart';
import 'package:adminrocket/controller/schedule/get_schedule.dart';
import 'package:adminrocket/controller/shop/get_shop.dart';
import 'package:adminrocket/core/app_exception/app_exception.dart';
import 'package:adminrocket/core/notification/firebase_messaging_service.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/car/car.dart';
import 'package:adminrocket/model/car/car_hive.dart';
import 'package:adminrocket/model/holiday/holiday.dart';
import 'package:adminrocket/model/holiday/holiday_hive.dart';
import 'package:adminrocket/model/schedule/schedule.dart';
import 'package:adminrocket/model/schedule/schedule_hive.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/model/shop/shop_hive.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/model/user/user_hive.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

part 'setting_event.dart';
part 'setting_state.dart';
part 'setting_bloc.freezed.dart';

@lazySingleton
class SettingBloc extends Bloc<SettingEvent, SettingState> {
  SettingBloc() : super(SettingState.initial()) {
    on<SettingEvent>((event, emit) async {
      await event.when(  
        onRegister: (user, isNew) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidUser(user)) {
              throw const ValidationException('Data user tidak lengkap');
            }

            await registerUser(
              userData: user!,
              branchId: 'cbgIndraprasta'
            );
            
            if(isNew ?? false) {
              await updateNewUser(user.keycloakId!, false);
              await FirebaseMessagingService.registerFcmTokenForUser(user.keycloakId!);
            }

            emit(state.copyWith(
              status: StatusNow.successCreate,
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menambah user');
          }
        },
        onAddCar: (car, phone) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidCar(car)) {
              throw const ValidationException('Data mobil tidak lengkap');
            }

            final carId = await addCar(
              userId: phone!,
              carData: car!
            );

            final box = await Hive.openBox<CarHive>(
              'cars',
              encryptionCipher: HiveAesCipher(await getKey())
            );
            final carHive = box.get(carId);

            emit(state.copyWith(
              status: StatusNow.successCreate,
              cars: [...state.cars, carHive!.toCar()],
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
          } catch (e) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal menyimpan data, silahkan coba lagi'
            ));
          }
        },
        onEditProfile: (user) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidUser(user)) {
              throw const ValidationException('Data user tidak lengkap');
            }

            final updates = <String, dynamic>{};

            if (user!.name != state.user?.name) {
              updates['name'] = user.name;
            }
            if (user.phone != state.user?.phone) {
              updates['phone'] = user.phone;
            }

            if (updates.isNotEmpty) {
              await editProfile(
                userData: User(  
                  keycloakId: state.user!.keycloakId,
                  id: state.user!.id!,
                  name: updates['name'] ?? user.name,
                  phone: updates['phone'] ?? user.phone
                ),
                branchId: 'cbgIndraprasta',
              );

              final box = await Hive.openBox<UserHive>(
                'user',
                encryptionCipher: HiveAesCipher(await getKey())
              );
              final userHive = box.get(state.user!.keycloakId); 
              emit(state.copyWith(
                user: userHive?.toUser(),
              ));
            }

            emit(state.copyWith(
              status: StatusNow.successEdit,
              message: 'Berasil mengedit data'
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit user');
          }
        },
        onEditShop: (shop) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidShop(shop)) {
              throw const ValidationException('Data cucian tidak lengkap');
            }

            final updates = <String, dynamic>{};

            if (shop!.address != state.shop?.address) {
              updates['address'] = shop.address;
            }
            if (shop.email != state.shop?.email) {
              updates['email'] = shop.email;
            }
            if (shop.phone != state.shop?.phone) {
              updates['phone'] = shop.phone;
            }

            if (updates.isNotEmpty) {
              await editShop(
                branchId: 'cbgIndraprasta',
                shopData: Shop(  
                  address: updates['address'] ?? shop.address,
                  email: updates['email'] ?? shop.email,
                  phone: updates['phone'] ?? shop.phone
                ),
              );

              final box = await Hive.openBox<ShopHive>(
                'shop',
                encryptionCipher: HiveAesCipher(await getKey())
              );
              final shopHive = box.get('cbgIndraprasta'); 
              emit(state.copyWith(
                shop: shopHive?.toShop(),
              ));
            }

            emit(state.copyWith(
              status: StatusNow.successEdit,
              message: 'Berasil mengedit data'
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit shop');
          }
        },
        onEditSchedules: () async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            for (final newSchedule in state.schedules) {
              final oldSchedule = state.originalSchedules.firstWhere(
                (s) => s.day == newSchedule.day,
                orElse: () => newSchedule,
              );

              // ✅ hanya update kalau ada perubahan
              if (newSchedule.startTime != oldSchedule.startTime ||
                  newSchedule.closeTime != oldSchedule.closeTime) {
                await editSchedule(
                  branchId: state.shop?.id ?? 'cbgIndraprasta',
                  scheduleData: Schedule(  
                    day: newSchedule.day,
                    startTime: newSchedule.startTime,
                    closeTime: newSchedule.closeTime,
                  ),
                );
              }
            }

            // ambil data terbaru shop dari Hive
            final scheduleBox = await Hive.openBox<ScheduleHive>(
              'schedules',
              encryptionCipher: HiveAesCipher(await getKey())
            );
            final scheduleHive = scheduleBox.values;
            final schedules = scheduleHive.map((e) => e.toSchedule()).toList();

            emit(state.copyWith(
              schedules: schedules,
              originalSchedules: schedules,
              status: StatusNow.successEdit,
              message: 'Berhasil mengedit data',
            ));
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal mengedit data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit schedule');
          }
        },
        onSaveSchedules: (schedules) {
          emit(state.copyWith(schedules: schedules!));
        },
        onAddHoliday: (holiday) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidHoliday(holiday)) {
              throw const ValidationException('Data liburan tidak lengkap');
            }
            if(holiday!.dateUntil!.isBefore(holiday.dateFrom!)) {
              throw const ValidationException('Berikan tanggal yang tepat');
            }

            final holidayId = await addHoliday(
              holidayData: holiday,
              branchId: 'cbgIndraprasta'
            );

            final box = await Hive.openBox<HolidayHive>(
              'holidays',
              encryptionCipher: HiveAesCipher(await getKey())
            );

            final holidayHive = box.get(holidayId);
            emit(state.copyWith(
              status: StatusNow.successCreate,
              holidays: [...state.holidays, holidayHive!.toHoliday()],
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menambah holiday');
          }
        },
        onEditHoliday: (holiday) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidHoliday(holiday)) {
              throw const ValidationException('Data liburan tidak lengkap');
            }
            if(holiday!.dateUntil!.isBefore(holiday.dateFrom!)) {
              throw const ValidationException('Berikan tanggal yang tepat');
            }

            final updates = <String, dynamic>{};

            if (holiday.title != state.holiday?.title) {
              updates['title'] = holiday.title;
            }
            if (holiday.desc != state.holiday?.desc) {
              updates['desc'] = holiday.desc;
            }
            if (holiday.dateFrom != state.holiday?.dateFrom) {
              updates['dateFrom'] = holiday.dateFrom;
            }
            if (holiday.dateUntil != state.holiday?.dateUntil) {
              updates['dateUntil'] = holiday.dateUntil;
            }

            if (updates.isNotEmpty) {
              await editHoliday(
                branchId: 'cbgIndraprasta', 
                holidayData: Holiday(  
                  id: holiday.id,
                  title: updates['title'] ?? holiday.title,
                  desc: updates['desc'] ?? holiday.desc,
                  dateFrom: updates['dateFrom'] ?? holiday.dateFrom,
                  dateUntil: updates['dateUntil'] ?? holiday.dateUntil,
                ),
              );

              final updatedHolidays = state.holidays.map((h) {
                if (h.id == holiday.id) {
                  return h.copyWith(
                    title: updates['title'] ?? h.title,
                    desc: updates['desc'] ?? h.desc,
                    dateFrom: updates['dateFrom'] ?? h.dateFrom,
                    dateUntil: updates['dateUntil'] ?? h.dateUntil,
                  );
                }
                return h;
              }).toList();

              emit(state.copyWith(
                holidays: updatedHolidays,
                holiday: updatedHolidays.firstWhere((h) => h.id == h.id), // update car aktif
              ));
            }

            emit(state.copyWith(
              status: StatusNow.successEdit,
              message: 'Berasil mengedit data'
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit holiday');
          }
        },
        onDeleteHoliday: () async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            await deleteHolidays(
              branchId: 'cbgIndraprasta',
              holidayIds: state.holidayIds
            );
        
            // update state.cars → hapus yang sesuai
            final updatedHolidays = state.holidays
              .where((h) => !state.holidayIds.contains(h.id))
              .toList();

            emit(state.copyWith(
              holidays: updatedHolidays,
              holiday: state.holiday != null && state.holidayIds.contains(state.holiday!.id)
                ? null
                : state.holiday,
              status: StatusNow.successDelete,
              message: 'Berhasil menghapus data',
            ));
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal menghapus data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menghapus holiday');
          }
        },
        onHolidayIdsChange: (id) {
          final newSelected = Set<String>.from(state.holidayIds);
          if (newSelected.contains(id)) {
            newSelected.remove(id);
          } else {
            newSelected.add(id!);
          }
          emit(state.copyWith(  
            holidayIds: newSelected
          ));
        },
        onLoadSetting: (keycloakId) async {
          emit(state.copyWith(status: StatusNow.loading));
          final user = await getProfile(
            keycloakId: keycloakId ?? '',
            branchId: 'cbgIndraprasta'
          );
          final shop = await getShop(branchId: 'cbgIndraprasta');
          final schedules = await getSchedule(branchId: 'cbgIndraprasta');
          final holidays = await getHoliday(branchId: 'cbgIndraprasta');
          final cars = await getAllCars(); 

          if (user != null && shop != null) {
            emit(state.copyWith(
              user: user, 
              shop: shop,
              schedules: schedules,
              holidays: holidays,
              originalSchedules: schedules,
              cars: cars,
              status: StatusNow.successLoad
            ));
          } else {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Mohon periksa jaringan anda'
            ));
          }
        },
        onLoadAndWait: (completer, keycloakId) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            final shop = await getShop(
              branchId: 'cbgIndraprasta',
              useCache: false
            );
            final user = await getProfile(
              branchId: 'cbgIndraprasta',
              keycloakId: keycloakId,
              useCache: false
            );
            final schedules = await getSchedule(
              branchId: 'cbgIndraprasta',
              useCache: false
            );
            final holidays = await getHoliday(
              branchId: 'cbgIndraprasta',
              useCache: false
            );
            final cars = await getAllCars(
              useCache: false
            ); 

            if (shop != null) {
              emit(state.copyWith(
                shop: shop,
                user: user,
                schedules: schedules,
                holidays: holidays,
                originalSchedules: schedules,
                cars: cars,
                status: StatusNow.successLoad
              ));
            } else {
              emit(state.copyWith(
                status: StatusNow.failure,
                message: 'Mohon periksa jaringan anda'
              ));
            }

            completer.complete();  
          } catch (_) {
            emit(state.copyWith(status: StatusNow.failure));
            completer.complete();
          }
        },
        onResetHolidayIds: () {
          emit(state.copyWith(holidayIds: {}));
        },
        onResetStatus: () {
          emit(state.copyWith(status: StatusNow.initial));
        },
        onReset: () {
          emit(SettingState.initial());
        }
      );
    });
  }
}
