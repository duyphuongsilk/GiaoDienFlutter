import 'package:flutter/material.dart';
import 'package:flutterlearning/Responsive%20Dashboard/Screens/DSKH/Models/DSKH_Model.dart';

class DSKHListItem extends StatelessWidget {
  final DSKH dskh;
  final bool selected;
  final VoidCallback? onTap;

  const DSKHListItem({
    super.key,
    required this.dskh,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasDebt = dskh.No_Cuoi_Ki != '0';

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 91,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xffdcecfb) : Colors.white,
          border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
        ),
        child: Row(
          children: [
            // Avatar
            SizedBox(
              width: 62,
              height: 62,
              child: Image.asset(
                dskh.Image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Container(
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.person, color: Colors.grey),
                  );
                },
              ),
            ),

            const SizedBox(width: 14),

            // Nội dung
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        hasDebt ? Icons.attach_money : Icons.star,
                        size: 18,
                        color: hasDebt ? Colors.red : Colors.amber.shade700,
                      ),

                      const SizedBox(width: 4),

                      Expanded(
                        child: Text(
                          '${dskh.TEN_KH} - ${dskh.SDT}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: hasDebt ? Colors.red : Colors.amber.shade800,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),

                  if (hasDebt)
                    Text(
                      '\$  ${dskh.No_Cuoi_Ki}',
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    )
                  else
                    const Text('0', style: TextStyle(fontSize: 13)),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Text(
                          dskh.Ngay_Tao,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),

                      const SizedBox(width: 4),

                      GestureDetector(
                        onTap: () {
                          print('Đã click 1');
                        },
                        child: const Icon(
                          Icons.edit_outlined,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(width: 8),

                      GestureDetector(
                        onTap: () {
                          print('Đã click 2');
                        },
                        child: const Icon(
                          Icons.check_circle,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          print('Đã click 3');
                        },
                        child: const Icon(
                          Icons.play_circle_outline,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
