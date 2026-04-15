import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/blocs/getter/getter_bloc.dart';
import 'package:adminrocket/view/widgets/containers/container_employee.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_confirmation.dart';
import 'package:adminrocket/view/widgets/overlays/show_cu_employee.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:auto_route/auto_route.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class EmployeePage extends StatelessWidget {
  const EmployeePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<GetterBloc, GetterState>(
      listener: (_, state) {
        switch (state.status) {
          case StatusNow.successDelete:
            showSuccess(context, content: state.message);
            context.router.popUntilRoot();
            context.read<GetterBloc>().add(const GetterEvent.onResetStatus());
            break;

          case StatusNow.failure:
            showAlert(context, title: 'Perhatian', content: state.message);
            context.read<GetterBloc>().add(const GetterEvent.onResetStatus());
            break;

          default:
            break;
        }
      },
      child: SafeArea(  
        child: ScrollConfiguration(
          behavior: const ScrollBehavior().copyWith(overscroll: false),
          child: SingleChildScrollView(
            child: Padding(  
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: BlocSelector<GetterBloc, GetterState, List<User>>(
                selector: (state) => state.users,
                builder: (_, users) {
                  final filtered = users.where(
                    (u) => u.role == 'admin' || u.role == 'pegawai',
                  ).toList();
                
                  return Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: filtered.map((user) {
                          return ContainerEmployee(  
                            user: user,
                            onTapDelete: () {
                              showConfirmation(
                                context, 
                                title: 'Perhatian', 
                                content: 'Ingin menghapus karyawan ini?', 
                                onYes: () {
                                  context.read<GetterBloc>().add(GetterEvent.onEditRoleUser(
                                    user: User(  
                                      id: user.id,
                                      keycloakId: user.keycloakId,
                                      role: 'user'
                                    )
                                  ));
                                }
                              );
                            },
                            onTapEdit: () {
                              showCuEmployee(
                                context,
                                user: user,
                                users: users
                              );
                            },
                          );
                        }).toList(),
                      ),
                      0.height12,
                      GestureDetector(
                        onTap: () {
                          showCuEmployee(
                            context, 
                            isAdd: true,
                            users: users
                          );
                        },
                        child: DottedBorder(
                          options: const RoundedRectDottedBorderOptions(
                            strokeWidth: 2,
                            dashPattern: [3, 6],
                            color: CustomColors.primaryColor,
                            radius: Radius.circular(8),
                          ),
                          child: Container(  
                            height: 50,
                            width: MediaQuery.of(context).size.width - 12,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8)
                            ),
                            child: Row(  
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Icon(  
                                  Icons.add_circle_outline_rounded,
                                  color: CustomColors.primaryColor,
                                ),
                                0.width8,
                                const Text(
                                  'Tambah Karyawan',
                                  style: TextStyle(  
                                    color: CustomColors.primaryColor,
                                    fontWeight: FontWeight.bold,
                          
                                  )
                                )
                              ],
                            )
                          ),
                        ),
                      ),
                    ],
                  );
                }
              )
            ),
          ),
        )
      ),
    );
  }
}