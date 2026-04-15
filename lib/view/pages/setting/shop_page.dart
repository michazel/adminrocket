import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/ext.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/shop/shop.dart';
import 'package:adminrocket/view/blocs/setting/setting_bloc.dart';
import 'package:adminrocket/view/widgets/buttons/btn.dart';
import 'package:adminrocket/view/widgets/overlays/show_success.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

@RoutePage()
class ShopPage extends StatefulWidget {
  final Shop? shop;

  const ShopPage({
    super.key,
    this.shop
  });

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final ValueNotifier<Map<String, dynamic>> formData = ValueNotifier({
    'address': '',
    'phone': '',
    'email': '',
  });

  @override
  void initState() {
    final data = widget.shop?.toJson() ?? {};

    formData.value = {
      'address': data['address'] ?? '',
      'phone': data['phone'] ?? '',
      'email': data['email'] ?? '',
    };

    addressController.text = formData.value['address'] ?? '';
    phoneController.text = formatPhoneNumber(formData.value['phone'] ?? '');
    emailController.text = formData.value['email'] ?? '';

    super.initState();
  }

  @override
  void dispose() {
    addressController.dispose();
    phoneController.dispose();
    emailController.dispose();
    formData.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingBloc, SettingState>(
      listener: (_, state) {
        switch(state.status) {
          case StatusNow.successEdit:
            showSuccess(
              context,
              content: state.message
            );
            context.router.maybePop();

            context.read<SettingBloc>().add(const SettingEvent.onResetStatus());
          default: 
            break;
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
                        0.height16,
                        ValueListenableBuilder(
                          valueListenable: formData,
                          builder: (_, val, child) => TextField(
                            controller: addressController,
                            onChanged: (val) {
                              formData.value = {
                                ...formData.value,
                                'address': val.trim(),
                              };
                            }, 
                            decoration: InputDecoration(
                              isDense: true,
                              prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 16), 
                                child: SvgPicture.asset(
                                  val['address'] != ''
                                    ? CustomSvg.addressActive
                                    : CustomSvg.addressInactive,
                                  fit: BoxFit.contain,
                                  height: 22,
                                  width: 22,
                                ),
                              ),
                              hintText: 'Contoh: Indraprasta',
                              hintStyle: const TextStyle(  
                                color: CustomColors.grey,
                                fontSize: 12
                              ),
                              fillColor: Colors.white
                            ),
                            keyboardType: TextInputType.multiline,
                            minLines: 1,
                            maxLines: null,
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
                              keyboardType: TextInputType.emailAddress,
                            ),
                          ),
                        ),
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
                              onTap: status == StatusNow.loading ? null : () {
                                final shop = Shop(
                                  id: widget.shop?.id,
                                  address: val['address'],
                                  phone: val['phone'],
                                  email: val['email'],
                                );
                                
                                context.read<SettingBloc>().add(SettingEvent.onEditShop(
                                  shop: shop
                                ));
                              },
                              colorBtn: (val['address']!.isNotEmpty && val['email']!.isNotEmpty 
                                  && val['phone']!.isNotEmpty) 
                              ? CustomColors.primaryColor
                              : CustomColors.grey,
                              text: 'Simpan',
                              textColor: Colors.white,
                              fontSize: 12,
                              borderRadius: BorderRadius.circular(8),
                              child: status == StatusNow.loading ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white
                                ),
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
    );
  }
}