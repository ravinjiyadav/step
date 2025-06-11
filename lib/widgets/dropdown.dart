import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class DropDownWidget extends StatelessWidget {
  final items;
  const DropDownWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return DropdownButton2(
      customButton: Icon(Icons.arrow_drop_down),

      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Column(
            children: [
              Row(
                children: [
                  Image.network(item.imageUrl, width: 24, height: 24),
                  const SizedBox(width: 8),
                  Text(item.label),
                ],
              ),
              if (!item.isLast) const Divider(height: 8, thickness: 1),
            ],
          ),
        );
      }).toList(),
      onChanged: (item) {},
    );
  }
}
