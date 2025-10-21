import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/Address.dart';

class AdressItem extends StatelessWidget {
  const AdressItem({super.key, required this.address, required this.onDelete});
  final Address address;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onDelete,
      child: Container(
       padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white, 
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              spreadRadius: 0,
              blurRadius: 2,
            ),
          ],
          borderRadius: BorderRadius.all(Radius.circular(14))
        ),
        margin: EdgeInsets.symmetric(horizontal:  8).copyWith(top: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.place, size: 18, color: primaryColor),
                SizedBox(width: 5,),
                Text(
                  '${address.getCityName()}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                 style: TextStyle(
                    fontWeight: FontWeight.w500,
                  color: Colors.black87,
                  ),
                ),
              ],
            ),
          SizedBox(height: 8,),
            Text(
              '${address.getAdressName()}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
              fontWeight: FontWeight.w500,
            ),
            ),
          SizedBox(height: 8,),
            Text(
              '${address.telephone!.join(", ")}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
            ),
            ),
          ],
        ),
      ),
    );
  }
}
