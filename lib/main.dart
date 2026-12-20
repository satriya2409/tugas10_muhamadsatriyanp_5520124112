
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TodoPage(),
  ));
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController controller = TextEditingController();

  List<Map<String, dynamic>> todos = [];

  void tambahTodo() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      todos.add({
        'judul': controller.text.trim(),
        'selesai': false,
      });
    });

    controller.clear();
  }

  void hapusTodo(int index) {
    setState(() {
      todos.removeAt(index);
    });
  }

  void ubahStatus(int index, bool value) {
    setState(() {
      todos[index]['selesai'] = value;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Masukkan To-Do',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: tambahTodo,
                  child: const Text('Tambah'),
                ),
              ],
            ),
          ),
          Expanded(
            child: todos.isEmpty
                ? const Center(
                    child: Text('Belum ada To-Do'),
                  )
                : ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Checkbox(
                          value: todos[index]['selesai'],
                          onChanged: (value) {
                            ubahStatus(index, value ?? false);
                          },
                        ),
                        title: Text(
                          todos[index]['judul'],
                          style: TextStyle(
                            decoration: todos[index]['selesai']
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: todos[index]['selesai']
                                ? Colors.grey
                                : Colors.black,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () => hapusTodo(index),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
