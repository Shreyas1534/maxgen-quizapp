import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'custom_input_field.dart';

class SelectionDialog extends StatelessWidget {
  final String title;
  final List<String> items;
  final Function(String) onSelect;

  const SelectionDialog({
    super.key,
    required this.title,
    required this.items,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      content: SizedBox(
        width: Get.width * 0.9,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomInputField(
              hintText: "Search $title",
              suffixIcon: const Icon(Icons.search),
            ),
            const Divider(),
            SizedBox(
              height: Get.height * 0.4,
              child: SingleChildScrollView(
                child: Column(
                  children: items.map((item) {
                    return ListTile(
                      title: Text(item),
                      onTap: () => onSelect(item),
                    );
                  }).toList(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
