import 'dart:convert';

import 'package:flutter/material.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Notes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const NotesHomePage(),
    );
  }
}

class NotesHomePage extends StatefulWidget {
  const NotesHomePage({super.key});

  @override
  State<NotesHomePage> createState() => _NotesHomePageState();
}

class _NotesHomePageState extends State<NotesHomePage> {

  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  int get index => notes.length;

  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    notes = [
      {
        "id": 1,
        "title": "Task 1",
        "content": "Task has done",
      },
      {
        "id": 2,
        "title": "Task 2",
        "content": "Task is in Progress",
      }
    ];
    super.initState();
  }

  _showAddDialog() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('New Note'),
        content: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: contentController,
                decoration: const InputDecoration(labelText: 'Content'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if(titleController.text.trim().isNotEmpty && contentController.text.trim().isNotEmpty){
                setState(() {
                  notes.add({
                    "id": index + 1,
                    "title": titleController.text,
                    "content": contentController.text,
                  });
                });
              } else {
                print("Something went wrong");
              }
              titleController.clear();
              contentController.clear();
              Navigator.pop(context);
              print(json.encode(notes));
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  _showEditDialog(Map<String, dynamic> note) {
    titleController.text = note["title"];
    contentController.text = note["content"];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Note'),
        content: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: contentController,
                decoration: const InputDecoration(labelText: 'Content'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),

          ElevatedButton(
            onPressed: () {
              if (titleController.text.trim().isNotEmpty &&
                  contentController.text.trim().isNotEmpty) {

                setState(() {
                  final index = notes.indexWhere((e) => e["id"] == note["id"]);

                  if (index != -1) {
                    notes[index]["title"] = titleController.text;
                    notes[index]["content"] = contentController.text;
                  }
                });

              }

              titleController.clear();
              contentController.clear();
              Navigator.pop(context);
            },
            child: Text('Update'),
          ),
        ],
      ),
    );
  }

  deleteNote(int noteId){
    notes.removeWhere((note) {
      return note["id"] == noteId;
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Notes'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              onTap: () {},
              title: Text(notes[index]["title"], maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 16),),
              subtitle: Text(notes[index]["content"], maxLines: 1, overflow: TextOverflow.ellipsis,  style: TextStyle(fontSize: 14),),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,   // 👈
                children: [
                  InkWell(
                    onTap: (){
                      _showEditDialog(notes[index]);
                    },
                    child: Icon(Icons.edit_note),
                  ),
                  SizedBox(width: 08),
                  InkWell(
                    onTap: (){
                      deleteNote(notes[index]["id"]);
                    },
                    child: Icon(Icons.delete, size: 18,),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDialog(),
        label: const Text('Add Note'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
