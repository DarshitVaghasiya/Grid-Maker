/*
import 'package:flutter/material.dart';
import 'package:grid_maker/Models/text_model.dart';

class EditableTextField extends StatefulWidget {
  final TextItem item;
  final VoidCallback onDone;
  final VoidCallback onDelete;

  const EditableTextField({
    super.key,
    required this.item,
    required this.onDone,
    required this.onDelete,
  });

  @override
  State<EditableTextField> createState() => EditableTextFieldState();
}

class EditableTextFieldState extends State<EditableTextField> {
  late TextEditingController controller;
  late FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.item.text);
    focusNode = FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // 🟦 TEXT FIELD BOX
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade600),
          ),
          child: IntrinsicWidth(
            child: Theme(
              data: Theme.of(context).copyWith(
                textSelectionTheme: const TextSelectionThemeData(
                  cursorColor: Colors.black,
                  selectionHandleColor: Colors.blue,
                ),
              ),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                autofocus: true,
                maxLines: 1,
                style: TextStyle(
                  fontSize: widget.item.fontSize,
                  fontWeight: FontWeight.w600,
                  color: widget.item.color,
                  fontFamily: widget.item.fontFamily
                ),
                decoration: const InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                ),
                onSubmitted: (_) {
                  widget.item.text = controller.text;
                  widget.onDone();
                },
                onEditingComplete: () {
                  widget.item.text = controller.text;
                  widget.onDone();
                },
              ),
            ),
          ),
        ),

        // ❌ CLOSE / DELETE BUTTON
        Positioned(
          top: -10,
          right: -10,
          child: GestureDetector(
            onTap: widget.onDelete,
            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                size: 18,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

*/
