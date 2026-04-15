import 'dart:math';

import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/blocs/employee/employee_bloc.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/widgets/choose_custom/custom_dropdown.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:flutter/material.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

void showCuEmployee(
  BuildContext context, {
    bool isAdd = false,
    User? user,
    required List<User> users
  }) async {
  final employeeBloc = context.read<EmployeeBloc>();
  final getterBloc = context.read<GetterBloc>();
  final TextEditingController nameController = TextEditingController(text: user?.name ?? '');
  final TextEditingController phoneController = TextEditingController(text: user?.name ?? '');
  final TextEditingController emailController = TextEditingController(text: user?.email ?? '');
  final ValueNotifier<String> formData = ValueNotifier(user?.role ?? '');

  await showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: Colors.black.withValues(alpha: 0.15), 
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => BlocProvider.value(
      value: getterBloc,
      child: BlocProvider.value(
        value: employeeBloc,
        child: BlocListener<GetterBloc, GetterState>(
          listener: (_, state) {
            switch (state.status) {
              case StatusNow.successEdit:
              case StatusNow.successCreate:
                showSuccess(context, content: state.message);
                Navigator.of(context, rootNavigator: true).pop();
                break;

              default:
                break;
            }
          },
          child: Center(
            child: Container(
              width: MediaQuery.of(context).size.width - 48,
              decoration: BoxDecoration(  
                color: Colors.white,
                borderRadius: BorderRadius.circular(12)
              ),
              child: Padding(  
                padding: const EdgeInsets.all(24),
                child: ScrollConfiguration(
              behavior: const ScrollBehavior().copyWith(overscroll: false),
                  child: SingleChildScrollView(
                    child: Column(  
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(  
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(  
                              isAdd ? 'Tambah Karyawan' : 'Edit Karyawan',
                              style: const TextStyle(  
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black,
                                decoration: TextDecoration.none,
                                fontFamily: 'Inter'
                              )
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context, rootNavigator: true).pop();
                              },
                              child: SvgPicture.asset(
                                CustomSvg.cancel,
                                height: 22,
                                width: 22,
                              )
                            )
                          ],
                        ),
                        0.height16,
                        Container(  
                          width: MediaQuery.of(context).size.width - 48 - 48,
                          height: 1,
                          color: CustomColors.grey,
                        ),
                        0.height24,
                        const Text(  
                          'Nama Karyawan',
                          style: TextStyle(  
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            decoration: TextDecoration.none,
                            fontFamily: 'Inter'
                          )
                        ),
                        0.height8,
                        BlocSelector<EmployeeBloc, EmployeeState, List<User>>(
                          selector: (state) => state.searchedUsers,
                          builder: (_, searchedUsers) {
                            final filteredSearchedUsers = searchedUsers
                            .where((u) => u.role == 'user')
                            .toList();
                  
                            return Column(
                              children: [
                                Material(
                                  color: Colors.transparent,
                                  child: TextField(
                                    controller: nameController,
                                    onChanged: (val) {
                                      context.read<EmployeeBloc>().add(EmployeeEvent.onSearchUser(
                                        query: val,
                                        users: users
                                      ));
                                    },
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      hintText: 'Masukan Nama Lengkap',
                                      hintStyle: TextStyle(  
                                        color: CustomColors.grey,
                                        fontSize: 12
                                      ),
                                      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16)
                                    ),
                                    keyboardType: TextInputType.name,
                                  ),
                                ),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 400),
                                  height: filteredSearchedUsers.isNotEmpty ? (min(filteredSearchedUsers.length, 3) * 60) + 35 : 0,
                                  width: MediaQuery.of(context).size.width - 24,
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.05),
                                        blurRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: ScrollConfiguration(
                                    behavior: const ScrollBehavior().copyWith(overscroll: false),
                                    child: SingleChildScrollView(
                                      child: Column(
                                        children: filteredSearchedUsers.map((u) {
                                          return GestureDetector(
                                            onTap: () {
                                              // update AppointmentBloc dengan user terpilih
                                              context.read<EmployeeBloc>().add(
                                                EmployeeEvent.onSelectedUserChange(
                                                  selectedUser: u,
                                                ),
                                              );
                                                          
                                              context.read<EmployeeBloc>().add(const EmployeeEvent.onSearchUser(
                                                query: '',
                                                users: []
                                              ));
                                      
                                              // isi textfield dengan nama user terpilih
                                              nameController.text = u.name ?? '';
                                            },
                                            child: Container(  
                                              height: 60,
                                              width: MediaQuery.of(context).size.width - 24,
                                              padding: const EdgeInsets.only(left: 12),
                                              margin: const EdgeInsets.only(bottom: 8),
                                              decoration: BoxDecoration(
                                                color: CustomColors.semiWhite,
                                                borderRadius: BorderRadius.circular(8)
                                              ),
                                              child: Column(  
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(  
                                                    u.name ?? '-',
                                                    style: const TextStyle(  
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.normal,
                                                      fontSize: 12,
                                                      fontFamily: 'Inter',
                                                      decoration: TextDecoration.none
                                                    )
                                                  ),
                                                  0.height4,
                                                  Text(  
                                                    u.phone ?? '-',
                                                    style: const TextStyle(  
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.normal,
                                                      fontSize: 12,
                                                      fontFamily: 'Inter',
                                                      decoration: TextDecoration.none
                                                    )
                                                  ),
                                                  0.height4,
                                                  Text(  
                                                    u.email ?? '-',
                                                    style: const TextStyle(  
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.normal,
                                                      fontSize: 12,
                                                      fontFamily: 'Inter',
                                                      decoration: TextDecoration.none
                                                    )
                                                  )
                                                ],
                                              )
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }
                        ),
                        0.height12,
                        const Text(  
                          'Nomor Telepon',
                          style: TextStyle(  
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            decoration: TextDecoration.none,
                            fontFamily: 'Inter'
                          )
                        ),
                        0.height8,
                        BlocSelector<EmployeeBloc, EmployeeState, User?>(
                          selector: (state) => state.selectedUser,
                          builder: (_, selectedUser) {
                            phoneController.text = user?.phone ?? selectedUser?.phone ?? '';
                    
                            return Material(
                              color: Colors.transparent,
                              child: TextField(
                                controller: phoneController,
                                decoration: const InputDecoration(
                                  isDense: true,
                                  hintText: 'Masukan Nomer Telepon',
                                  hintStyle: TextStyle(  
                                    color: CustomColors.grey,
                                    fontSize: 12
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16)
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                              ),
                            );
                          }
                        ),
                        0.height12,
                        const Text(  
                          'e-mail',
                          style: TextStyle(  
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            decoration: TextDecoration.none,
                            fontFamily: 'Inter'
                          )
                        ),
                        0.height8,
                        BlocSelector<EmployeeBloc, EmployeeState, User?>(
                          selector: (state) => state.selectedUser,
                          builder: (_, selectedUser) {
                            emailController.text = user?.email ?? selectedUser?.email ?? '';
                    
                            return Material(
                              color: Colors.transparent,
                              child: TextField(
                                controller: emailController,
                                decoration: const InputDecoration(
                                  isDense: true,
                                  hintText: 'Masukan Alamat Email',
                                  hintStyle: TextStyle(  
                                    color: CustomColors.grey,
                                    fontSize: 12
                                  ),
                                  contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16)
                                ),
                                keyboardType: TextInputType.emailAddress
                              ),
                            );
                          } 
                        ),
                        0.height12,
                        const Text(  
                          'Role',
                          style: TextStyle(  
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                            decoration: TextDecoration.none,
                            fontFamily: 'Inter'
                          )
                        ),
                        0.height8,
                        ValueListenableBuilder(
                          valueListenable: formData,
                          builder: (_, val, child) => Material(
                            color: Colors.transparent,
                            child: CustomDropdown(
                              selectedItem: val,
                              onChanged: (role) {
                                formData.value = role;
                              },
                              hint: 'Pilih Role',
                              itemLabel: (val) => val,
                              items: const ['Admin', 'Pegawai'],
                            ),
                          ),
                        ),
                        0.height20,
                        BlocSelector<EmployeeBloc, EmployeeState, User?>(
                          selector: (state) => state.selectedUser,
                          builder: (_, selectedUser) => Row(  
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Btn(  
                                width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                                colorBtn: CustomColors.primaryColor,
                                text: isAdd ? 'Batal' : 'Hapus',
                                textColor: Colors.white,
                                fontSize: 12,
                                borderRadius: BorderRadius.circular(12),
                                onTap: isAdd ? () {
                                  Navigator.of(context, rootNavigator: true).pop();
                                } : () {
                                  showConfirmation(
                                    context, 
                                    title: 'Perhatian', 
                                    content: 'Ingin menghapus karyawan ini?', 
                                    onYes: () {
                                      getterBloc.add(GetterEvent.onEditRoleUser(
                                        user: User(  
                                          id: user?.id ?? selectedUser?.id,
                                          keycloakId: user?.keycloakId ?? selectedUser?.keycloakId,
                                          role: 'user'
                                        ),
                                      ));
                                    }
                                  );
                                }
                              ),
                              BlocSelector<GetterBloc, GetterState, StatusNow>(
                                selector: (state) => state.status,
                                builder: (_, status) => ValueListenableBuilder(
                                  valueListenable: formData,
                                  builder: (_, val, child) => Btn(  
                                    width: (MediaQuery.of(context).size.width - 48 - 48 - 8) / 2,
                                    colorBtn: Colors.white,
                                    text: isAdd ? 'Tambah' : 'Simpan',
                                    textColor: CustomColors.primaryColor,
                                    fontSize: 12,
                                    borderRadius: BorderRadius.circular(12),
                                    borderBtn: Border.all(
                                      color: CustomColors.primaryColor,
                                      width: 1
                                    ),
                                    onTap: status != StatusNow.loading && val.isNotEmpty
                                    && (user != null || selectedUser != null) ? () {
                                      getterBloc.add(GetterEvent.onEditRoleUser(
                                        user: User(  
                                          id: user?.id ?? selectedUser?.id,
                                          keycloakId: user?.keycloakId ?? selectedUser?.keycloakId,
                                          role: val
                                        )
                                      ));
                                    } : () {
                                      showAlert(
                                        context, 
                                        title: 'Perhatian', 
                                        content: 'Mohon untuk bisa mengisi form yang telah disediakan'
                                      );
                                    },
                                    child: status == StatusNow.loading ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: CustomColors.primaryColor
                                      ),
                                    ) : null
                                  ),
                                ),
                              )
                            ]
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              )
            ),
          ),
        ),
      ),
    ),
  ).then((_) {
    Future.delayed(const Duration(milliseconds: 300), () {
      nameController.dispose();
      phoneController.dispose();
      emailController.dispose();
      formData.dispose();
    });
    if(context.mounted) {
      context.read<GetterBloc>().add(const GetterEvent.onResetStatus());
      context.read<EmployeeBloc>().add(const EmployeeEvent.onSearchUser(query: '', users: []));
      context.read<EmployeeBloc>().add(const EmployeeEvent.onSelectedUserChange(selectedUser: null));
    }
  });
}