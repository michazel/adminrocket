import 'dart:async';

import 'package:adminrocket/controller/area/add_area.dart';
import 'package:adminrocket/controller/area/delete_areas.dart';
import 'package:adminrocket/controller/area/edit_area.dart';
import 'package:adminrocket/controller/area/edit_area_active.dart';
import 'package:adminrocket/controller/area/get_area.dart';
import 'package:adminrocket/controller/category/add_category.dart';
import 'package:adminrocket/controller/category/delete_categories.dart';
import 'package:adminrocket/controller/category/edit_category.dart';
import 'package:adminrocket/controller/category/get_category.dart';
import 'package:adminrocket/controller/service/add_service.dart';
import 'package:adminrocket/controller/service/delete_services.dart';
import 'package:adminrocket/controller/service/edit_service.dart';
import 'package:adminrocket/controller/service/get_service.dart';
import 'package:adminrocket/core/app_exception/app_exception.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/area/area.dart';
import 'package:adminrocket/model/area/area_hive.dart';
import 'package:adminrocket/model/category_service/category_service.dart';
import 'package:adminrocket/model/category_service/category_service_hive.dart';
import 'package:adminrocket/model/service/service.dart';
import 'package:adminrocket/model/service/service_hive.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

part 'service_event.dart';
part 'service_state.dart';
part 'service_bloc.freezed.dart';

@injectable
class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  ServiceBloc() : super(ServiceState.initial()) {
    Map<String, Timer> debounceMap = {};

    on<ServiceEvent>((event, emit) async {
      await event.when(
        onServiceIdsChange: (id) {
          final newSelected = Set<String>.from(state.serviceIds);
          if (newSelected.contains(id)) {
            newSelected.remove(id);
          } else {
            newSelected.add(id!);
          }
          emit(state.copyWith(  
            serviceIds: newSelected,
            areaIds: {},
            categoryIds: {}
          ));
        },
        onAreaActiveIdsChange: (id) async {
          if (id == null) return;

          final newSelected = Set<String>.from(state.areaActiveIds);
          final isActive = !newSelected.contains(id);

          if (isActive) {
            newSelected.add(id);
          } else {
            newSelected.remove(id);
          }

          emit(state.copyWith(
            areaActiveIds: newSelected,
            areas: state.areas.map((area) {
              if (area.id == id) {
                return area.copyWith(isActive: isActive);
              }
              return area;
            }).toList(),
          ));

          // batalkan timer hanya untuk id ini
          debounceMap[id]?.cancel();

          // buat timer baru khusus id ini
          debounceMap[id] = Timer(const Duration(seconds: 3), () async {
            await editAreaActive(
              branchId: 'cbgIndraprasta',
              areaId: id,
              isActive: isActive,
            );

            debounceMap.remove(id);
          });
        },
        onAreaIdsChange: (id) {
          final newSelected = Set<String>.from(state.areaIds);
          if (newSelected.contains(id)) {
            newSelected.remove(id);
          } else {
            newSelected.add(id!);
          }
          emit(state.copyWith(  
            areaIds: newSelected,
            serviceIds: {},
            categoryIds: {}
          ));
        },
        onCategoryIdsChange: (id) {
          final newSelected = Set<String>.from(state.categoryIds);
          if (newSelected.contains(id)) {
            newSelected.remove(id);
          } else {
            newSelected.add(id!);
          }
          emit(state.copyWith(  
            categoryIds: newSelected,
            serviceIds: {},
            areaIds: {}
          ));
        },
        onAddService: (service, categoryId) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidService(service)) {
              throw const ValidationException('Data service tidak lengkap');
            }

            final serviceId = await addService(
              serviceData: Service(
                name: service!.name,
                duration: service.duration,
                point: service.point,
                isRedeem: service.isRedeem,
                isCompliment: service.isCompliment,
                price: service.price
              ),
              branchId: 'cbgIndraprasta',
              categoryId: categoryId!
            );

            final box = await Hive.openBox<ServiceHive>(
              'services',
              encryptionCipher: HiveAesCipher(await getKey())
            );

            final serviceHive = box.get(serviceId);
            emit(state.copyWith(
              status: StatusNow.successCreate,
              services: [...state.services, serviceHive!.toService()],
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menyimpan service');
          }
        },
        onAddArea: (area) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidArea(area, state.categoryIds)) {
              throw const ValidationException('Data area tidak lengkap');
            }

            final areaId = await addArea(
              areaData: Area(  
                name: area!.name,
                desc: area.desc,
                isActive: false,
                allowedCategories: state.categoryIds.toList()
              ),
              branchId: 'cbgIndraprasta'
            );

            final box = await Hive.openBox<AreaHive>(
              'areas',
              encryptionCipher: HiveAesCipher(await getKey())
            );

            final areaHive = box.get(areaId);
            emit(state.copyWith(
              status: StatusNow.successCreate,
              areas: [...state.areas, areaHive!.toArea()],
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menyimpan area');
          }
        },
        onAddCategory: (category) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidCategory(category)) {
              throw const ValidationException('Data category tidak lengkap');
            }

            final categoryId = await addCategory(
              categoryData: CategoryService(
                category: category!.category,
                choose: category.choose,
                isMandatory: category.isMandatory
              ),
              branchId: 'cbgIndraprasta'
            );

            final box = await Hive.openBox<CategoryServiceHive>(
              'categories',
              encryptionCipher: HiveAesCipher(await getKey())
            );

            final categoryHive = box.get(categoryId);
            emit(state.copyWith(
              status: StatusNow.successCreate,
              categories: [...state.categories, categoryHive!.toCategory()],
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menyimpan category');
          }
        },
        onEditService: (service, categoryId) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidService(service)) {
              throw const ValidationException('Data service tidak lengkap');
            }

            final updates = <String, dynamic>{};

            if (service!.name != state.service?.name) {
              updates['name'] = service.name;
            }
            if (service.duration != state.service?.duration) {
              updates['duration'] = service.duration;
            }
            if (service.point != state.service?.point) {
              updates['point'] = service.point;
            }
            if (service.isCompliment != state.service?.isCompliment) {
              updates['isCompliment'] = service.isCompliment;
            }
            if (service.isRedeem != state.service?.isRedeem) {
              updates['isRedeem'] = service.isRedeem;
            }
            if (service.price != state.service?.price) {
              updates['price'] = service.price;
            }

            if (updates.isNotEmpty) {
              await editService(
                branchId: 'cbgIndraprasta',
                categoryId: categoryId!,
                serviceData: Service(  
                  id: service.id,
                  name: updates['name'] ?? service.name,
                  duration: updates['duration'] ?? service.duration,
                  point: updates['point'] ?? service.point,
                  isCompliment: updates['isCompliment'] ?? service.isCompliment,
                  isRedeem: updates['isRedeem'] ?? service.isRedeem,
                  price: updates['price'] ?? service.price
                ),
              );

              final updatedService = state.services.map((h) {
                if (h.id == service.id) {
                  return h.copyWith(
                    name: updates['name'] ?? h.name,
                    duration: updates['duration'] ?? h.duration,
                    point: updates['point'] ?? h.point,
                    isCompliment: updates['isCompliment'] ?? h.isCompliment,
                    isRedeem: updates['isRedeem'] ?? h.isRedeem,
                    price: updates['price'] ?? h.price,
                  );
                }
                return h;
              }).toList();

              emit(state.copyWith(
                services: updatedService,
                service: updatedService.firstWhere((h) => h.id == h.id), // update car aktif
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit service');
          }
        },
        onEditArea: (area) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidArea(area, state.categoryIds)) {
              throw const ValidationException('Data area tidak lengkap');
            }

            final updates = <String, dynamic>{};

            if (area!.name != state.area?.name) {
              updates['name'] = area.name;
            }
            if (area.desc != state.area?.desc) {
              updates['desc'] = area.desc;
            }
            if (state.categoryIds != (state.area?.allowedCategories?.toSet() ?? {})) {
              updates['allowedCategories'] = state.categoryIds.toList();
            }

            if (updates.isNotEmpty) {
              await editArea(
                branchId: 'cbgIndraprasta',
                areaData: Area(  
                  id: area.id,
                  name: updates['name'] ?? area.name,
                  desc: updates['desc'] ?? area.desc,
                  allowedCategories: updates['allowedCategories'] ?? area.allowedCategories
                ),
              );

              final updatedArea = state.areas.map((h) {
                if (h.id == area.id) {
                  return h.copyWith(
                    name: updates['name'] ?? h.name,
                    desc: updates['desc'] ?? h.desc,
                    allowedCategories: updates['allowedCategories'] ?? h.allowedCategories,
                  );
                }
                return h;
              }).toList();

              emit(state.copyWith(
                areas: updatedArea,
                area: updatedArea.firstWhere((h) => h.id == h.id), // update car aktif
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit area');
          }
        },
        onEditCategory: (category) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            if (!isValidCategory(category)) {
              throw const ValidationException('Data category tidak lengkap');
            }

            final updates = <String, dynamic>{};

            if (category!.category != state.category?.category) {
              updates['category'] = category.category;
            }
            if (category.choose != state.category?.choose) {
              updates['choose'] = category.choose;
            }
            if (category.isMandatory != state.category?.isMandatory) {
              updates['isMandatory'] = category.isMandatory;
            }

            if (updates.isNotEmpty) {
              await editCategory(
                branchId: 'cbgIndraprasta',
                categoryData: CategoryService(  
                  id: category.id,
                  category: updates['category'] ?? category.category,
                  choose: updates['choose'] ?? category.choose,
                  isMandatory: updates['isMandatory'] ?? category.isMandatory
                ),
              );

              final updatedCategories = state.categories.map((h) {
                if (h.id == category.id) {
                  return h.copyWith(
                    category: updates['category'] ?? h.category,
                    choose: updates['choose'] ?? h.choose,
                    isMandatory: updates['isMandatory'] ?? h.isMandatory,
                  );
                }
                return h;
              }).toList();

              emit(state.copyWith(
                categories: updatedCategories,
                category: updatedCategories.firstWhere((h) => h.id == h.id), // update car aktif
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
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal mengedit category');
          }
        },
        onDeleteService: () async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            await deleteServices(
              branchId: 'cbgIndraprasta',
              servicesIds: state.serviceIds,
            );
        
            // update state.cars → hapus yang sesuai
            final updatedService = state.services
              .where((h) => !state.serviceIds.contains(h.id))
              .toList();

            emit(state.copyWith(
              services: updatedService,
              service: state.service != null && state.serviceIds.contains(state.service!.id)
                ? null
                : state.service,
              status: StatusNow.successDelete,
              message: 'Berhasil menghapus data',
            ));
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal menghapus data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menghapus service');
          }
        },
        onDeleteArea: () async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            await deleteAreas(
              branchId: 'cbgIndraprasta',
              areaIds: state.areaIds
            );
        
            // update state.cars → hapus yang sesuai
            final updatedAreas = state.areas
              .where((h) => !state.areaIds.contains(h.id))
              .toList();

            emit(state.copyWith(
              areas: updatedAreas,
              area: state.area != null && state.areaIds.contains(state.area!.id)
                ? null
                : state.area,
              status: StatusNow.successDelete,
              message: 'Berhasil menghapus data',
            ));
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal menghapus data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menghapus area');
          }
        },
        onDeleteCategory: () async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            await deleteCategories(
              branchId: 'cbgIndraprasta',
              categoryIds: state.categoryIds
            );
        
            // update state.cars → hapus yang sesuai
            final updatedCategories = state.categories
              .where((h) => !state.categoryIds.contains(h.id))
              .toList();

            emit(state.copyWith(
              categories: updatedCategories,
              category: state.category != null && state.categoryIds.contains(state.category!.id)
                ? null
                : state.category,
              status: StatusNow.successDelete,
              message: 'Berhasil menghapus data',
            ));
          } catch (e, s) {
            emit(state.copyWith(
              status: StatusNow.failure,
              message: 'Gagal menghapus data, silahkan coba lagi'
            ));
            FirebaseCrashlytics.instance.recordError(e, s, reason: 'Gagal menghapus category');
          }
        },
        onLoadService: () async {
          emit(state.copyWith(status: StatusNow.loading));
          final categories = await getCategory(branchId: 'cbgIndraprasta');
          final services = await getService(branchId: 'cbgIndraprasta');
          final areas = await getArea(branchId: 'cbgIndraprasta');

          final areaActiveIds = areas
            .where((a) => a.isActive!) 
            .map((a) => a.id!) 
            .toSet();
          
          emit(state.copyWith(
            categories: categories,
            services: services,
            areas: areas,
            areaActiveIds: areaActiveIds,
            status: StatusNow.successLoad
          ));
        },
        onLoadAndWait: (completer) async {
          emit(state.copyWith(status: StatusNow.loading));

          try {
            final categories = await getCategory(
              branchId: 'cbgIndraprasta',
              useCache: false
            );
            final services = await getService(
              branchId: 'cbgIndraprasta',
              useCache: false
            );
            final areas = await getArea(
              branchId: 'cbgIndraprasta',
              useCache: false
            );

            final areaActiveIds = areas
              .where((a) => a.isActive!) 
              .map((a) => a.id!) 
              .toSet();
            
            emit(state.copyWith(
              categories: categories,
              services: services,
              areas: areas,
              areaActiveIds: areaActiveIds,
              status: StatusNow.successLoad
            ));

            completer.complete();  
          } catch (_) {
            emit(state.copyWith(status: StatusNow.failure));
            completer.complete();
          }
        },
        onResetStatus: () {
          emit(state.copyWith(status: StatusNow.initial));
        },
        onResetIds: () {
          emit(state.copyWith(
            serviceIds: {},
            areaIds: {},
            categoryIds: {}
          ));
        },
        onReset: () {
          emit(ServiceState.initial());
        }
      );
    });
  }
}
