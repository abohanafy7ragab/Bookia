import 'package:bookia/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';

class GovernorateSheet extends StatelessWidget {
  final List <String>? items ;
  const GovernorateSheet({super.key, this.selected,this.items});

  final String? selected;


  /// دالة جاهزة لفتح الـ sheet وترجّع المحافظة المختارة
  static Future<String?> show(BuildContext context, {String? selected,List<String>?item}) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (_) => GovernorateSheet(selected: selected,items:item ,),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.65,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
            child: Text(
              'Select Governorate',
              style: AppTextStyle.f18Black3
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items?.length,
              itemBuilder: (context, i) {
                final isSelected = items?[i] == selected;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                  title: Text(
                    items?[i]??"",
                    style: AppTextStyle.f18Black3
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: Color(0xFFBFA054))
                      : null,
                  onTap: () => Navigator.pop(context, items?[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}