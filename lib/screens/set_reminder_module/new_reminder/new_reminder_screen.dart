import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/new_remainder_controller.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class NewReminderScreen extends StatefulWidget {
  const NewReminderScreen({super.key});

  @override
  State<NewReminderScreen> createState() => _NewReminderScreenState();
}

class _NewReminderScreenState extends State<NewReminderScreen> {
  @override
  Widget build(BuildContext context) {

    final NewReminderController controller = Get.find();
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "New Reminder",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // TextField(
            //   controller:controller.ctrl,
            //   readOnly: true,
            //   style: TextStyle(color: Colors.white),
            //   decoration: InputDecoration(
            //     hintText: 'Choose Reminder Type',
            //     hintStyle: TextStyle(color: Colors.grey[400]),
            //     filled: true,
            //     fillColor: Colors.grey[850],
            //     suffixIcon: PopupMenuButton<ReminderType>(
            //       icon: Icon(Icons.arrow_drop_down, color: Colors.white),
            //       color: Colors.grey[900],
            //       constraints: BoxConstraints(minWidth: 200),
            //       itemBuilder: (ctx) {
            //         return widget.types.map((t) {
            //           final isLast = t == widget.types.last;
            //           return PopupMenuItem<ReminderType>(
            //             value: t,
            //             child: Column(
            //               children: [
            //                 ListTile(
            //                   leading: Icon(t.icon, color: Colors.white),
            //                   title: Text(
            //                     t.label,
            //                     style: TextStyle(color: Colors.white),
            //                   ),
            //                   dense: true,
            //                   contentPadding: EdgeInsets.zero,
            //                 ),
            //                 if (!isLast) Divider(color: Colors.grey[700]),
            //               ],
            //             ),
            //           );
            //         }).toList();
            //       },
            //       onSelected: (t) {
            //         setState(() {
            //           _selected = t;
            //           _ctrl.text = t.label;
            //         });
            //       },
            //     ),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(8),
            //       borderSide: BorderSide.none,
            //     ),
            //   ),
            // ),
        
        
          ],
        ),
      ),
    );
  }
}

class ReminderType {
  final String label;
  final IconData icon;
  ReminderType(this.label, this.icon);
}

class ReminderDropdownField extends StatefulWidget {
  final List<ReminderType> types;
  ReminderDropdownField({Key? key, required this.types}) : super(key: key);
  @override
  _ReminderDropdownFieldState createState() => _ReminderDropdownFieldState();
}

class _ReminderDropdownFieldState extends State<ReminderDropdownField> {
  ReminderType? _selected;
  final TextEditingController _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _ctrl,
      readOnly: true,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Choose Reminder Type',
        hintStyle: TextStyle(color: Colors.grey[400]),
        filled: true,
        fillColor: Colors.grey[850],
        suffixIcon: PopupMenuButton<ReminderType>(
          icon: Icon(Icons.arrow_drop_down, color: Colors.white),
          color: Colors.grey[900],
          constraints: BoxConstraints(minWidth: 200),
          itemBuilder: (ctx) {
            return widget.types.map((t) {
              final isLast = t == widget.types.last;
              return PopupMenuItem<ReminderType>(
                value: t,
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(t.icon, color: Colors.white),
                      title: Text(
                        t.label,
                        style: TextStyle(color: Colors.white),
                      ),
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    if (!isLast) Divider(color: Colors.grey[700]),
                  ],
                ),
              );
            }).toList();
          },
          onSelected: (t) {
            setState(() {
              _selected = t;
              _ctrl.text = t.label;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
