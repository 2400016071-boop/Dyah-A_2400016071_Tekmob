import 'package:flutter/material.dart';
import '../models/task.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task;

  const AddTaskScreen({super.key, this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();

  final descController = TextEditingController();

  final deadlineController = TextEditingController();

  String priority = "Tinggi";

  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      titleController.text = widget.task!.title;

      descController.text = widget.task!.description;

      deadlineController.text = widget.task!.deadline;

      priority = widget.task!.priority;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F3FF),

      appBar: AppBar(
        backgroundColor: const Color(0xffF5F3FF),

        elevation: 0,

        iconTheme: const IconThemeData(color: Colors.black),

        title: Text(
          widget.task == null ? "Tambah Tugas" : "Edit Tugas",

          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                "Judul Tugas",

                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: titleController,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Masukkan judul tugas",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),

                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Deskripsi",

                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: descController,
                maxLines: 5,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Masukkan deskripsi tugas",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),

                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Deadline",

                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: deadlineController,

                readOnly: true,

                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2024),
                    lastDate: DateTime(2030),
                  );

                  if (pickedDate != null) {
                    TimeOfDay? pickedTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );

                    if (pickedTime != null) {
                      String date =
                          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";

                      String time =
                          "${pickedTime.hour}:${pickedTime.minute.toString().padLeft(2, '0')}";

                      deadlineController.text = "$date  $time";
                    }
                  }
                },

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  hintText: "Pilih tanggal & waktu",

                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: Color(0xff7C3AED),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),

                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Prioritas",

                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),

              const SizedBox(height: 10),

              DropdownButtonFormField(
                value: priority,

                items: const [
                  DropdownMenuItem(value: "Rendah", child: Text("Rendah")),

                  DropdownMenuItem(value: "Sedang", child: Text("Sedang")),

                  DropdownMenuItem(value: "Tinggi", child: Text("Tinggi")),
                ],

                onChanged: (value) {
                  setState(() {
                    priority = value!;
                  });
                },

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),

                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff7C3AED),

                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  onPressed: () {
                    Task task = Task(
                      title: titleController.text,

                      description: descController.text,

                      deadline: deadlineController.text,

                      priority: priority,

                      isDone: widget.task?.isDone ?? false,
                    );

                    Navigator.pop(context, task);
                  },

                  child: Text(
                    widget.task == null ? "Simpan Tugas" : "Update Tugas",

                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
