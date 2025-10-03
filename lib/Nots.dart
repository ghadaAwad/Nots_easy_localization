import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class NotesPage extends StatefulWidget {
  @override
  _NotesPageState createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final List<Map<String, String>> _notes = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final Random _random = Random();
  int _selectedBottomIndex = -1;

  final List<Color> colors = [
    Colors.redAccent,
    Colors.blueAccent,
    Color.fromARGB(255, 39, 218, 131),
    Colors.purpleAccent,
    Colors.orangeAccent,
    Color.fromARGB(255, 75, 1, 44),
  ];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? notesJson = prefs.getString('notes');
    if (notesJson != null) {
      final List decoded = jsonDecode(notesJson);
      setState(() {
        _notes.clear();
        _notes.addAll(decoded.map((e) => Map<String, String>.from(e)));
      });
    }
  }

  Future<void> _saveNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String notesJson = jsonEncode(_notes);
    await prefs.setString('notes', notesJson);
  }

  void _addNote(String title, String content) {
    if (title.isEmpty && content.isEmpty) return;
    setState(() {
      _notes.add({
        "title": title,
        "content": content,
        "color": colors[_random.nextInt(colors.length)].value.toString(),
      });
    });
    _saveNotes();
    _titleController.clear();
    _contentController.clear();
    Navigator.pop(context);
  }

  void _deleteNote(int index) {
    setState(() {
      _notes.removeAt(index);
    });
    _saveNotes();
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add Note"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(hintText: "Enter title"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _contentController,
              decoration: InputDecoration(hintText: "Enter content"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () =>
                _addNote(_titleController.text, _contentController.text),
            child: Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 1, 41, 100),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 1, 41, 100),
        title: Text("My Notes", style: TextStyle(color: Colors.white)),
        actions: [
          TextButton.icon(
            onPressed: _showAddDialog,
            icon: Icon(Icons.add, color: Colors.white),
            label: Text(
              "Add New",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: _notes.isEmpty
          ? Center(
              child: Text(
                "No notes yet, add some!",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: EdgeInsets.all(8),
              itemCount: _notes.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                Color noteColor = Color(int.parse(_notes[index]["color"]!));
                return Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: noteColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "10:00 AM Today", // تاريخ وهمي
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        _notes[index]["title"] ?? "",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Expanded(
                        child: Text(
                          _notes[index]["content"] ?? "",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.white),
                            onPressed: () => _deleteNote(index),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        color: Colors.black12,
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(5, (i) {
            IconData iconData;
            switch (i) {
              case 0:
                iconData = Icons.home;
                break;
              case 1:
                iconData = Icons.favorite;
                break;
              case 2:
                iconData = Icons.search;
                break;
              case 3:
                iconData = Icons.settings;
                break;
              case 4:
                iconData = Icons.person;
                break;
              default:
                iconData = Icons.circle;
            }
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedBottomIndex = i;
                });
              },
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _selectedBottomIndex == i
                      ? Colors.blueAccent
                      : Colors.transparent,
                ),
                child: Icon(
                  iconData,
                  color: _selectedBottomIndex == i ? Colors.white : Colors.grey,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
