import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:project/Utils/utils.dart';
import 'package:project/Widgets/round_button.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final postController = TextEditingController();
  bool loading = false;
  final databaseRef = FirebaseDatabase.instance.ref("Unique");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Center(child: Text("Add post Screen")),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 30),
            TextFormField(
              controller: postController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "What's on your mind",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            RoundButton(
              title: "Add",
              loading: loading,
              onTap: () {
                setState(() {
                  loading = true;
                });
                String id = DateTime.now().millisecondsSinceEpoch.toString();
                databaseRef
                    .child(id)
                    .set({'title': postController.text.toString(), "id": id})
                    .then((value) {
                      setState(() {
                        loading = false;
                      });
                      Utils().toastMessage("post uploaded");
                    })
                    .onError((error, stackTrace) {
                      setState(() {
                        loading = false;
                      });
                      Utils().toastMessage(error.toString());
                    });
              },
            ),
          ],
        ),
      ),
    );
  }
}
