import 'package:firebase_auth/firebase_auth.dart';

import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:project/Utils/utils.dart';
import 'package:project/authentication/login_screen.dart';
import 'package:project/post/add_post_sceen.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final ref = FirebaseDatabase.instance.ref('Unique');
  final searchFilter = TextEditingController();
  final auth = FirebaseAuth.instance;
  final editController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.deepPurple,
        title: Center(
          child: Text("post screen", style: TextStyle(color: Colors.white)),
        ),
        actions: [
          IconButton(
            onPressed: () {
              auth
                  .signOut()
                  .then((value) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  })
                  .onError((error, stackTrace) {
                    Utils().toastMessage(error.toString());
                  });
            },
            icon: Icon(Icons.logout_outlined, color: Colors.white),
          ),
        ],
      ),

      body: Column(
        children: [
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextFormField(
              controller: searchFilter,
              decoration: InputDecoration(
                hintText: "Search",
                border: OutlineInputBorder(),
              ),
              onChanged: (String value) {
                setState(() {});
              },
            ),
          ),
          Expanded(
            child: FirebaseAnimatedList(
              query: ref,
              itemBuilder: (context, snapshot, animation, index) {
                final title = snapshot.child('title').value.toString();
                if (searchFilter.text.isEmpty) {
                  return ListTile(
                    title: Text(snapshot.child('title').value.toString()),
                    subtitle: Text(snapshot.child('id').value.toString()),
                    trailing: PopupMenuButton(
                      icon: Icon(Icons.more_vert, color: Colors.black),
                      itemBuilder:
                          (context) => [
                            PopupMenuItem(
                              value: 1,
                              onTap: () {
                                Navigator.pop(context);
                                showMyDialog(
                                  title,
                                  snapshot.child('id').value.toString(),
                                );
                              },
                              child: ListTile(
                                leading: Icon(Icons.edit),
                                title: Text('Edit'),
                              ),
                            ),
                            PopupMenuItem(
                              value: 2,
                              child: ListTile(
                                onTap: () {
                                  Navigator.pop(context);
                                  ref
                                      .child(
                                        snapshot.child('id').value.toString(),
                                      )
                                      .remove();
                                },
                                leading: Icon(Icons.delete),
                                title: Text('Delete'),
                              ),
                            ),
                          ],
                    ),
                  );
                } else if (title.toLowerCase().contains(
                  searchFilter.text.toLowerCase(),
                )) {
                  return ListTile(
                    title: Text(snapshot.child('title').value.toString()),
                    subtitle: Text(snapshot.child('id').value.toString()),
                  );
                } else {
                  return Container();
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPostScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> showMyDialog(String title, String id) async {
    editController.text = title;
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('update'),
          content: Container(
            child: TextField(
              controller: editController,
              decoration: InputDecoration(hintText: 'edit'),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ref
                    .child(id)
                    .update({'title': editController.text.toLowerCase()})
                    .then((value) {
                      Utils().toastMessage("post succesfully updated");
                    })
                    .onError((error, stackTrace) {
                      Utils().toastMessage(error.toString());
                    });
              },
              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }
}
          // Expanded(
          //   child: StreamBuilder(
          //     //it take up data from live stream and listen it whenever updation came on data it will modify and update it
          //     stream: ref.onValue,
          //     //ref.. is astream  which came from firebase real data base
          //     builder:
          //         (context, AsyncSnapshot<DatabaseEvent> snapshot)
          //         //in sanpshot from data base data it collect in form data base  event
          //         {
          //           if (!snapshot.hasData) {
          //             return CircularProgressIndicator();
          //           } else {
          //             //data is in form map
          //             //
          //             Map<dynamic, dynamic> map =
          //                 snapshot
          //                         .data!
          //                         //stream buuilder data
          //                         .snapshot
          //                         .value
          //                     as dynamic;
          //             //firebase real time data
          //             List<dynamic> list = [];
          //             //here we make empty list when we put map value in emty list
          //             list.clear();
          //             //when we use for new data
          //             list = map.values.toList();
          //             //taje value part no keys
          //             return ListView.builder(
          //               itemCount: snapshot.data!.snapshot.children.length,
          //               itemBuilder: (context, index) {
          //                 return ListTile(
          //                   title: Text(list[index]['title']),
          //                   subtitle: Text(list[index]['id']),
          //                 );
          //               },
          //             );
          //           }
          //         },
          //   ),
          // ),