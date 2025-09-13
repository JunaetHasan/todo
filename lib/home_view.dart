import 'package:flutter/material.dart';
import 'package:todo/main.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<Todoo> todos = [];
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _desTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TODO'),
        actions: [
          IconButton(
            onPressed: () {
              todos.clear();
              if (mounted) {
                setState(() {});
              }
            },
            icon: Icon(Icons.clear_all_rounded),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          return ListTile(
            onLongPress: () {
              todos[index].isDone = !todos[index].isDone;
              if (mounted) {
                setState(() {});
              }
            },
            trailing: InkWell(
              onTap: () {
                todos.removeAt(index);
                if (mounted) {
                  setState(() {});
                }
              },
              child: const Icon(Icons.delete, color: Colors.redAccent),
            ),
            leading: todos[index].isDone
                ? const Icon(Icons.done)
                : const Icon(Icons.close),
            title: Text(todos[index].title),
            subtitle: Text(todos[index].description),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        onPressed: () {
          showModelAddTodo();
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void showModelAddTodo() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Add New Todo",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _titleTEController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  hintText: "Title",
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _desTEController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  hintText: "Des",
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Todo add success')),);
                    Navigator.pop(context);
                    if (mounted) {


                      setState(() {});
                      _titleTEController.clear();
                      _desTEController.clear();
                    }
                    if (_titleTEController.text.isNotEmpty &&
                        _desTEController.text.isNotEmpty) {
                      todos.add(
                        Todoo(
                          _titleTEController.text.trim(),
                          _desTEController.text.trim(),
                          false,
                        ),
                      );
                    }
                  },
                  child: Text('Add'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
