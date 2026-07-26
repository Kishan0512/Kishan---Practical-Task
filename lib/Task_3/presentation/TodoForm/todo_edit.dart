import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practical/Task_3/Database/todo_controller.dart';
import 'package:kishan_practical/Task_3/const/const_strings.dart';
import 'package:kishan_practical/Task_3/presentation/TodoForm/todo_form.dart';

import '../../Database/todo_database.dart';
import '../../model/todo_model.dart';
import '../../repository/stepper.dart';

Rx<TextEditingController> titleEdit = TextEditingController().obs;
Rx<TextEditingController> discEdit = TextEditingController().obs;

class TodoEdit extends StatefulWidget {
  TodoEdit({super.key,required this.index,});
  final int index;

  @override
  State<TodoEdit> createState() => _TodoEditState();
}

class _TodoEditState extends State<TodoEdit> {
  TodoController controller = Get.find();

  Rx<StepperController> minutes = StepperController().obs;

  Rx<StepperController> second = StepperController().obs;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    titleEdit.value.text = controller.todos[widget.index].title;
    discEdit.value.text = controller.todos[widget.index].description;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 1.7,
      margin: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            "New Todo",
            style: TextStyle(fontFamily: fontFraunces, fontSize: 25),
          ),
          SizedBox(height: 20),
          Text("TITLE"),
          TextField(
            controller: titleEdit.value,
            decoration: InputDecoration(
              fillColor: Colors.grey.shade200,
              filled: true,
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
          SizedBox(height: 10),
          Text("DESCRIPTION"),
          TextField(
            controller: discEdit.value,
            maxLines: 3,
            decoration: InputDecoration(
              fillColor: Colors.grey.shade200,
              filled: true,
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
          SizedBox(height: 10),
          Text("TIMER"),
          Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Obx(
                      () => CountStepper(
                    controller: minutes.value,
                    defaultValue:  controller.todos[widget.index].min,
                    max: 5,
                    min: 0,
                    iconDecrementColor: Colors.red,
                    splashRadius: 25,
                    iconDecrement: Icon(Icons.remove),
                    iconIncrement: Icon(Icons.add),
                    onPressed: (newValue) {
                      minutes.refresh();
                    },
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Obx(
                      () => CountStepper(
                    controller: second.value,
                    defaultValue: controller.todos[widget.index].sec,
                    onBase: minutes.value.currentValue,
                    max: 60,
                    min: 0,
                    iconDecrementColor: Colors.red,
                    iconDecrement: Icon(Icons.remove),
                    iconIncrement: Icon(Icons.add),
                    splashRadius: 25,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Text(
            "Minute : Seconds - capped at 5:00",
            style: TextStyle(fontSize: 12, color: Colors.grey.shade200),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              ElevatedButton(
                style: ButtonStyle(
                  elevation: WidgetStatePropertyAll(0),
                  backgroundColor: WidgetStatePropertyAll(Colors.grey.shade200),
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                      side: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  "Cancel",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
              ElevatedButton(
                style: ButtonStyle(
                  elevation: WidgetStatePropertyAll(0),
                  backgroundColor: WidgetStatePropertyAll(Colors.black),
                  padding: WidgetStatePropertyAll(
                    EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                      side: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                onPressed: () async {
                  if (titleEdit.value.text.isEmpty || discEdit.value.text.isEmpty) {
                    Get.showSnackbar(
                      const GetSnackBar(
                        message: "Please fill all fields",
                        duration: Duration(seconds: 2),
                      ),
                    );
                  } else {
                    await TodoDatabase.instance.updateTodo(
                      controller.todos[widget.index].id ?? 0,
                      TodoModel(
                        id: controller.todos[widget.index].id,
                        title: titleEdit.value.text,
                        description: discEdit.value.text,
                        min: minutes.value.currentValue,
                        sec: minutes.value.currentValue == 5
                            ? 00
                            : second.value.currentValue,
                        status: "Todo",
                        remainMin: minutes.value.currentValue,
                        remainSec: minutes.value.currentValue == 5
                            ? 00
                            : second.value.currentValue,
                      ),
                    );
                    controller.setTodos(
                      await TodoDatabase.instance.getTodos(),
                    );
                    titles.value.text = "";
                    disc.value.text = "";
                    Get.back();
                  }
                },
                child: Text(
                  "Save",
                  style: TextStyle(color: Colors.orange, fontSize: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
