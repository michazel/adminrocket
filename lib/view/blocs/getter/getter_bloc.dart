import 'dart:async';

import 'package:adminrocket/controller/auth/add_user.dart';
import 'package:adminrocket/controller/auth/asign_role.dart';
import 'package:adminrocket/controller/profile/edit_role.dart';
import 'package:adminrocket/controller/profile/edit_user_point.dart';
import 'package:adminrocket/controller/getter/get_all_users.dart';
import 'package:adminrocket/core/app_exception/app_exception.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/model/user/user_hive.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

part 'getter_event.dart';
part 'getter_state.dart';
part 'getter_bloc.freezed.dart';

@injectable
class GetterBloc extends Bloc<GetterEvent, GetterState> {
  GetterBloc() : super(GetterState.initial()) {
    on<GetterEvent>((event, emit) async {
      await event.when( 
        onAddProfile: (user) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidUser(user)) {
              throw const ValidationException('Data user tidak lengkap');
            }

            await addUser(
              userData: user!,
              branchId: 'cbgIndraprasta'
            );

            final box = await Hive.openBox<UserHive>(
              'users',
              encryptionCipher: HiveAesCipher(await getKey())
            );
            final userHive = box.get(user.phone);

            emit(state.copyWith(
              users: [...state.users, userHive!.toUser()],
              status: StatusNow.successCreate,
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
        onLoad: () async { 
          emit(state.copyWith(status: StatusNow.loading));
          final users = await getAllUsers(branchId: 'cbgIndraprasta'); 

          if (users.isNotEmpty) {
            emit(state.copyWith(
              users: users,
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
            final users = await getAllUsers(
              branchId: 'cbgIndraprasta',
              useCache: false
            ); 

            emit(state.copyWith( 
              users: users, 
              status: StatusNow.successLoad
            )); 

            completer.complete();  
          } catch (_) {
            emit(state.copyWith(status: StatusNow.failure));
            completer.complete();
          }
        },
        onEditPoint: (point, user) async {
          try {
            await editUserPoint(
              userData: user!,
              branchId: 'cbgIndraprasta',
              pointDelta: point!
            );

            final box = await Hive.openBox<UserHive>(
              'users',
              encryptionCipher: HiveAesCipher(await getKey())
            );
            final updatedUser = box.get(user.keycloakId ?? user.phone)?.toUser();

            if (updatedUser != null) {
              final updatedUsers = state.users.map((u) {
                if (u.id == updatedUser.id) {
                  return updatedUser; 
                }
                return u;
              }).toList();

              emit(state.copyWith(users: updatedUsers));
            }
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal mengedit data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit point');
          }
        },
        onEditRoleUser: (user) async  {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if(user!.role!.isEmpty) {
              throw const ValidationException('Berikan role pada karyawan');
            }
            
            await editRole(
              userData: User(  
                id: user.id!,
                keycloakId: user.keycloakId,
                role: user.role!.toLowerCase()
              ), 
              branchId: 'cbgIndraprasta',
            );

            if(user.role == 'Admin') {
              manageRole(user.keycloakId!, 'admin', 'assign');
            } else {
              manageRole(user.keycloakId!, 'admin', 'remove');
            }

            final box = await Hive.openBox<UserHive>(
              'users',
              encryptionCipher: HiveAesCipher(await getKey())
            );
            final updatedUser = box.get(user.keycloakId)?.toUser();

            if (updatedUser != null) {
              final updatedUsers = state.users.map((u) {
                if (u.id == updatedUser.id) {
                  return updatedUser;
                }
                return u;
              }).toList();

              emit(state.copyWith(users: updatedUsers));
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit role');
          }
        },
        onSearchUser: (query) {
          final queryLower = query.toLowerCase();

          if (queryLower.isEmpty) {
            // kalau query kosong → tampilkan semua
            emit(state.copyWith(searchedUsers: state.users));
          } else {
            final filtered = state.users.where((u) {
              final name = u.name?.toLowerCase() ?? '';
              return name.contains(queryLower);
            }).toList();

            emit(state.copyWith(searchedUsers: filtered));
          }
        },
        onResetStatus: () {
          emit(state.copyWith(status: StatusNow.initial));
        },
      );
    });
  }
}
