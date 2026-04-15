import 'package:adminrocket/core/custom/custom_colors.dart';
import 'package:adminrocket/core/custom/custom_svg.dart';
import 'package:adminrocket/core/util.dart';
import 'package:adminrocket/model/stock/stock.dart';
import 'package:adminrocket/view/widgets/overlays/show_cu_stock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:adminrocket/core/ext.dart';

class ContainerStock extends StatelessWidget {
  final Stock stock;
  final bool readOnly;
  
  const ContainerStock({
    super.key,
    required this.stock,
    required this.readOnly
  });

  @override
  Widget build(BuildContext context) {
    return Container(  
      width: MediaQuery.of(context).size.width - 24,
      padding: const EdgeInsets.symmetric(vertical: 16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(  
        borderRadius: BorderRadius.circular(20),
        color: const Color.fromRGBO(249, 249, 249, 1)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(  
            children: [
              0.width12,
              Container(  
                width: 35,
                height: 35,
                decoration: BoxDecoration(  
                  color: stock.type == 'Supplies' 
                  ? const Color.fromRGBO(59, 130, 246, 0.2) 
                  : const Color.fromRGBO(245, 158, 11, 0.2),
                  shape: BoxShape.circle
                ),
                child: Center(  
                  child: Text(  
                    getInitials(stock.name ?? ''),
                    style: TextStyle(  
                      color: stock.type == 'Supplies' 
                      ? const Color.fromRGBO(59, 130, 246, 1) 
                      : const Color.fromRGBO(245, 158, 11, 1),
                      fontSize: 16,
                      fontWeight: FontWeight.bold
                    )
                  )
                )
              ),
              0.width16,
              Expanded(
                child: Column(  
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(  
                      stock.name ?? '',
                      style: const TextStyle(  
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 1,
                    ),
                    0.height4,
                    Text.rich(
                      TextSpan(  
                        children: [
                          const TextSpan(  
                            text: 'Biaya : ',
                            style: TextStyle(  
                              fontWeight: FontWeight.bold,
                              fontSize: 14
                            )
                          ),
                          TextSpan(  
                            text: "Rp ${NumberFormat("#,###", "id_ID").format(stock.price)} / ${stock.unit ?? ''}",
                            style: const TextStyle(  
                              fontSize: 14,
                              fontWeight: FontWeight.normal
                            )
                          )
                        ]
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              0.width16,
              Text(  
                "${stock.qty ?? ''} ${stock.unit ?? ''}"
              ),
              if(!readOnly) 0.width4,
              if(!readOnly) GestureDetector(
                onTap: () {
                  showCuStock(
                    context,
                    stock: stock
                  );
                },
                child: Container(  
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(  
                      color: CustomColors.primaryColor,
                      width: 1
                    ),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Center(  
                    child: SvgPicture.asset(
                      CustomSvg.pencil,
                      height: 14,
                      width: 14,
                    ),
                  )
                ),
              ),
              0.width12,
            ]
          ),
        ],
      )
    );
  }
}