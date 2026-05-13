import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';

class DetailScreen extends StatefulWidget {
  final Task task;
  final VoidCallback onDelete;

  const DetailScreen({super.key, required this.task, required this.onDelete});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F3FF),

      appBar: AppBar(
        backgroundColor: const Color(0xffF5F3FF),

        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),

        title: const Text(
          "Detail Tugas",

          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),

            child: Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(16),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),

                      blurRadius: 10,

                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 28,

                          backgroundColor: const Color(0xffE9D5FF),

                          child: const Icon(
                            Icons.description_outlined,

                            color: Color(0xff7C3AED),
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                widget.task.title,

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,

                                  fontSize: 20,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),

                                decoration: BoxDecoration(
                                  color: widget.task.isDone
                                      ? Colors.green.shade100
                                      : Colors.orange.shade100,

                                  borderRadius: BorderRadius.circular(20),
                                ),

                                child: Text(
                                  widget.task.isDone
                                      ? "Selesai"
                                      : "Belum Selesai",

                                  style: TextStyle(
                                    color: widget.task.isDone
                                        ? Colors.green
                                        : Colors.orange,

                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    detailItem(
                      Icons.calendar_today,
                      "Deadline",
                      widget.task.deadline,
                    ),

                    const SizedBox(height: 20),

                    detailItem(Icons.flag, "Prioritas", widget.task.priority),

                    const SizedBox(height: 20),

                    detailItem(
                      Icons.description,
                      "Deskripsi",
                      widget.task.description,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(16),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),

                      blurRadius: 10,

                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          "Status",

                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          widget.task.isDone ? "Selesai" : "Belum Selesai",

                          style: TextStyle(
                            fontWeight: FontWeight.bold,

                            fontSize: 22,

                            color: widget.task.isDone
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                      ],
                    ),

                    Switch(
                      activeColor: const Color(0xff7C3AED),

                      value: widget.task.isDone,

                      onChanged: (value) {
                        setState(() {
                          widget.task.isDone = value;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,

                        side: const BorderSide(color: Colors.red),

                        padding: const EdgeInsets.symmetric(vertical: 14),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: () {
                        widget.onDelete();

                        Navigator.pop(context);
                      },

                      icon: const Icon(Icons.delete),

                      label: const Text("Hapus Tugas"),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff7C3AED),

                        foregroundColor: Colors.white,

                        padding: const EdgeInsets.symmetric(vertical: 14),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AddTaskScreen(task: widget.task),
                          ),
                        );

                        if (result != null) {
                          setState(() {
                            widget.task.title = result.title;

                            widget.task.description = result.description;

                            widget.task.deadline = result.deadline;

                            widget.task.priority = result.priority;
                          });
                        }
                      },

                      icon: const Icon(Icons.edit),

                      label: const Text("Edit Tugas"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget detailItem(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Icon(icon, color: const Color(0xff7C3AED)),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(title, style: const TextStyle(color: Colors.grey)),

              const SizedBox(height: 4),

              Text(value, style: const TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ],
    );
  }
}
