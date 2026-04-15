import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:adminrocket/core/app_route/app_route.gr.dart';
import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/model/user/user.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/overlays/show_alert.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';

@RoutePage()
class AddProfilePage extends StatefulWidget {
  final Map<String, dynamic> data;
  
  const AddProfilePage({
    super.key,
    required this.data
  });

  @override
  State<AddProfilePage> createState() => _AddProfilePageState();
}

class _AddProfilePageState extends State<AddProfilePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final ValueNotifier<Map<String, String>> formData = ValueNotifier({
    'name': '',
    'phone': '',
    'email': '',
  });

  @override
  void initState() {

    formData.value['name'] = '${widget.data['given_name']} ${widget.data['family_name']}';
    formData.value['email'] = widget.data['email'];

    nameController.text = formData.value['name'] ?? '';
    emailController.text = formData.value['email'] ?? '';

    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    formData.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: const Center(
          child: SafeArea(
            child: Text(
              'Profile',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20
              ),
            ),
          ),
        ),
        automaticallyImplyLeading: false,
        leading: IconButton(  
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onPressed: () {
            context.router.maybePop();
          },
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            size: 18,
          )
        ),
        backgroundColor: Colors.white,
      ),
      body: BlocListener<SettingBloc, SettingState>(
        listener: (_, state) {
          if (state.status == StatusNow.successCreate) {
            showSuccess(
              context,
              content: state.message,
            );
            context.pushRoute(const FinishedAccountRoute());

            context.read<SettingBloc>().add(const SettingEvent.onResetStatus());
          } else if(state.status == StatusNow.failure) {
            showAlert(
              context, 
              title: 'Error', 
              content: state.message
            );
            context.read<SettingBloc>().add(const SettingEvent.onResetStatus());
          }
        },
        child: SafeArea(
          child: Padding(  
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ScrollConfiguration(
              behavior: const ScrollBehavior().copyWith(overscroll: false),
              child: SingleChildScrollView(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height - 56 - 48 + 12,
                  child: Stack(
                    children: [
                      Column(  
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Container(  
                              height: 122,
                              width: 122,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle
                              ),
                              child: ClipOval(
                                child: CachedNetworkImage(
                                  imageUrl: widget.data['picture'],
                                  fit: BoxFit.cover,
                                ),
                              )
                            ),
                          ),
                          0.height12,
                          const Align(
                            alignment: Alignment.center,
                            child: Text(
                              'Foto Profile',
                              style: TextStyle(  
                                fontWeight: FontWeight.bold,
                                fontSize: 16
                              ),
                            ),
                          ),
                          0.height20,
                          const Text.rich(  
                            TextSpan(  
                              children: [
                                TextSpan(  
                                  text: 'Nama Lengkap ',
                                  style: TextStyle(  
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  )
                                ),
                                TextSpan(  
                                  text: '*',
                                  style: TextStyle(  
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: CustomColors.primaryColor
                                  )
                                )
                              ]
                            )
                          ),
                          0.height8,
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => SizedBox(
                              width: MediaQuery.of(context).size.width - 24,
                              height: 50,
                              child: TextField(
                                controller: nameController,
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'name': val.trim(),
                                  };
                                },
                                decoration: InputDecoration(
                                  isDense: true,
                                  prefixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                    child: SvgPicture.asset(
                                      val['name'] != ''
                                        ? CustomSvg.userActive
                                        : CustomSvg.userInactive,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  hintText: 'Contoh: Budi',
                                  hintStyle: const TextStyle(  
                                    color: CustomColors.grey,
                                    fontSize: 12
                                  ),
                                  fillColor: Colors.white
                                ),
                                keyboardType: TextInputType.name,
                              ),
                            ),
                          ),
                          0.height20,
                          const Text.rich(  
                            TextSpan(  
                              children: [
                                TextSpan(  
                                  text: 'Nomer Telepon ',
                                  style: TextStyle(  
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  )
                                ),
                                TextSpan(  
                                  text: '*',
                                  style: TextStyle(  
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: CustomColors.primaryColor
                                  )
                                )
                              ]
                            )
                          ),
                          0.height8,
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => SizedBox(
                              width: MediaQuery.of(context).size.width - 24,
                              height: 50,
                              child: TextField(
                                controller: phoneController,
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'phone': val.trim(),
                                  };
                                },
                                decoration: InputDecoration(
                                  isDense: true,
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                    child: SvgPicture.asset(
                                      val['phone'] != ''
                                        ? CustomSvg.phoneActive
                                        : CustomSvg.phoneInactive,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  hintText: 'Contoh: 081234567891',
                                  hintStyle: const TextStyle(  
                                    color: CustomColors.grey,
                                    fontSize: 12
                                  )
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  formatPhone()
                                ],
                              ),
                            ),
                          ),
                          0.height20,
                          const Text.rich(  
                            TextSpan(  
                              children: [
                                TextSpan(  
                                  text: 'E-Mail ',
                                  style: TextStyle(  
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  )
                                ),
                                TextSpan(  
                                  text: '*',
                                  style: TextStyle(  
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: CustomColors.primaryColor
                                  )
                                )
                              ]
                            )
                          ),
                          0.height8,
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => SizedBox(
                              width: MediaQuery.of(context).size.width - 24,
                              height: 50,
                              child: TextField(
                                controller: emailController,
                                onChanged: (val) {
                                  formData.value = {
                                    ...formData.value,
                                    'email': val.trim(),
                                  };
                                },
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: const Color.fromRGBO(243, 243, 243, 1),
                                  isDense: true,
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.only(left: 12, right: 8, top: 16, bottom: 16), 
                                    child: SvgPicture.asset(
                                      val['email'] != ''
                                        ? CustomSvg.emailActive
                                        : CustomSvg.emailInactive,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  hintText: 'Contoh: rocket.carwash@gmail.com',
                                  hintStyle: const TextStyle(  
                                    color: CustomColors.grey,
                                    fontSize: 12
                                  )
                                ),
                                readOnly: true,
                                keyboardType: TextInputType.emailAddress,
                              ),
                            ),
                          ),
                          0.height8,
                          ValueListenableBuilder(
                            valueListenable: formData,
                            builder: (_, val, child) => (val['name'] != '' && val['email'] != '' && val['phone'] != '') 
                            ? const SizedBox.shrink() : const Text(
                              'Semua field harus diisi',
                              style: TextStyle(  
                                fontSize: 12,
                                color: CustomColors.primaryColor,
                                fontWeight: FontWeight.normal
                              )
                            )
                          )
                        ],
                      ),
                      BlocSelector<SettingBloc, SettingState, StatusNow>(
                        selector: (state) => state.status,
                        builder: (_, status) => Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ValueListenableBuilder(
                              valueListenable: formData,
                              builder: (_, val, child) => Btn(  
                                width: MediaQuery.of(context).size.width - 24,
                                onTap: status != StatusNow.loading
                                ? () async {
                                  context.read<SettingBloc>().add(SettingEvent.onRegister(
                                    user: User(  
                                      keycloakId: widget.data['sub'],
                                      name: val['name'],
                                      email: val['email'],
                                      phone: (val['phone'] as String).replaceAll('-', ''),
                                      pictureUrl: widget.data['picture']
                                    ),
                                    isNew: true
                                  ));
                                } : null,
                                colorBtn: (val['name']!.isNotEmpty && val['email']!.isNotEmpty 
                                && val['phone']!.isNotEmpty) 
                                ? CustomColors.primaryColor
                                : CustomColors.grey,
                                text: 'Selanjutnya',
                                textColor: Colors.white,
                                fontSize: 12,
                                borderRadius: BorderRadius.circular(8),
                                child: (status == StatusNow.loading) 
                                ? const SizedBox(
                                  height: 15,
                                  width: 15,
                                  child: CircularProgressIndicator(color: Colors.white,)
                                ) : null
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ),
        ),
      ),
    );
  }
}