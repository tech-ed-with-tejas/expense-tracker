import 'package:flutter/material.dart';

class AddTagDialog extends StatefulWidget {
  @override
  _AddTagDialogState createState() => _AddTagDialogState();
}

class _AddTagDialogState extends State<AddTagDialog> {
  final TextEditingController _nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Tag'),
      content: TextField(
        controller: _nameController,
        decoration: InputDecoration(labelText: 'Tag Name'),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            // ??add logic 
            Navigator.of(context).pop();
          },
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final tagName = _nameController.text;
            if (tagName.isNotEmpty) {
              // Add tag logic here
              Navigator.of(context).pop(tagName);
            }
          },
          child: Text('Add'),
        ),

        // https://author-ide.skills.network/render?token=eyJhbGciOiJIUzI…IjoxNzYwMjc2OTIwfQ.cRiIkTJlw4W0NDKxDsX10ZFrdO_vImNDX0gl8tyKgVs
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
