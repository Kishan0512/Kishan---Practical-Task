import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practical/Task_3/Database/todo_controller.dart';
import 'package:kishan_practical/Task_3/presentation/Details/details_page.dart';

import '../../Database/todo_database.dart';
import '../../const/const_strings.dart';
import '../TodoForm/todo_form.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TodoController controller = Get.put(TodoController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAll();
  }

  getAll() async {
    controller.setTodos(await TodoDatabase.instance.getTodos());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, kToolbarHeight * 2),
        child: Column(
          children: [
            AppBar(
              title: Text(
                title,
                style: TextStyle(
                  fontFamily: fontFraunces,
                  fontSize: 25,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: TextField(
                onChanged: controller.searchTodo,
                decoration: InputDecoration(
                  hintText: 'Search by title...',
                  hintStyle: const TextStyle(
                    color: Color(0xFF555555),
                    fontSize: 18,
                  ),
                  fillColor: Colors.grey.shade200,
                  filled: true,
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(left: 12, right: 8),
                    child: Icon(
                      Icons.search,
                      size: 25,
                      color: Color(0xFF4D4D4D),
                    ),
                  ),
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 48,
                    minHeight: 48,
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Obx(
        () => controller.searchTodos.isEmpty
            ? Center(child: Text("No Todo Found"))
            : ListView.builder(
                itemCount: controller.searchTodos.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: InkWell(
                      onTap: () {
                        Get.to(DetailsPage(index: index));
                      },
                      child: Card(
                        elevation: 0,
                        color: Colors.transparent,
                        shape: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      controller.searchTodos[index].title,
                                      style: TextStyle(
                                        fontFamily: fontFraunces,
                                        fontSize: 25,
                                      ),
                                    ),
                                  ),
                                  IconButton.filled(
                                    style: ButtonStyle(
                                      backgroundColor: WidgetStatePropertyAll(
                                        Colors.red,
                                      ),
                                    ),
                                    icon: Icon(Icons.delete),
                                    onPressed: () async {
                                      await TodoDatabase.instance.deleteTodo(
                                        controller.searchTodos[index].id ?? 0,
                                      );
                                      controller.setTodos(
                                        await TodoDatabase.instance.getTodos(),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              Text(
                                controller.searchTodos[index].description,
                                style: TextStyle(
                                  fontFamily: fontJetBrains,
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 10),
                              Wrap(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: Colors.red),
                                    ),
                                    child: Text(
                                      controller.searchTodos[index].status,
                                      style: TextStyle(
                                        fontFamily: fontFraunces,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: Colors.red),
                                    ),
                                    child: Text(
                                      "${controller.searchTodos[index].remainMin.toString().padLeft(2, "0")}:${controller.searchTodos[index].remainSec.toString().padLeft(2, "0")}",
                                      style: TextStyle(
                                        fontFamily: fontFraunces,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,

            context: context,
            builder: (context) {
              return TodoForm();
            },
          );
        },
        backgroundColor: Colors.black,
        child: Icon(Icons.add, color: Colors.orange),
      ),
    );
  }
}
