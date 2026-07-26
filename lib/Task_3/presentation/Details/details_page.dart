import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practical/Task_3/Database/todo_controller.dart';
import 'package:kishan_practical/Task_3/presentation/TodoForm/todo_edit.dart';

import '../../const/const_strings.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, this.index});

  final index;

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  TodoController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                isScrollControlled: true,
                context: context,
                builder: (context) {
                  return TodoEdit(index: widget.index);
                },
              );
            },
            icon: Icon(Icons.edit),
            color: Colors.black,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.red),
              ),
              child: Obx(
                () => Text(
                  controller.todos[widget.index].status,
                  style: TextStyle(fontFamily: fontFraunces, fontSize: 18),
                ),
              ),
            ),
            Obx(
              () => Text(
                controller.todos[widget.index].title,
                style: TextStyle(fontFamily: fontFraunces, fontSize: 38),
              ),
            ),
            Obx(
              () => Text(
                controller.todos[widget.index].description,
                style: TextStyle(fontFamily: fontJetBrains, fontSize: 18),
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: .center,
              children: [
                Obx(
                  () => Text(
                    "${controller.todos[widget.index].remainMin.toString().padLeft(2, "0")}:${controller.todos[widget.index].remainSec.toString().padLeft(2, "0")}",
                    style: TextStyle(fontFamily: fontJetBrains, fontSize: 45),
                  ),
                ),
              ],
            ),

            Spacer(),
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                IconButton.filled(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.green),
                  ),
                  onPressed: () {
                    controller.playTimer(widget.index);
                  },
                  icon: Icon(Icons.play_arrow, size: 50),
                ),
                IconButton.filled(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.orange),
                  ),
                  onPressed: () {
                    controller.pauseTimer(widget.index);
                  },
                  icon: Icon(Icons.pause, size: 50),
                ),
                IconButton.filled(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.red),
                  ),
                  onPressed: () {
                    controller.stopTimer(widget.index);
                  },
                  icon: Icon(Icons.stop, size: 50),
                ),
              ],
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
