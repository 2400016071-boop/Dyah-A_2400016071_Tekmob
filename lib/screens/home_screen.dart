import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> taskList = [
    Task(
      title: "Tugas Pemrograman Flutter",
      description: "Membuat aplikasi Reminder Tugas",
      deadline: "25 Mei 2024 23:59",
      priority: "Tinggi",
    ),

    Task(
      title: "Tugas Basis Data",
      description: "Membuat ERD dan normalisasi",
      deadline: "20 Mei 2024 23:59",
      priority: "Sedang",
      isDone: true,
    ),

    Task(
      title: "Tugas Jaringan Komputer",
      description: "Membuat laporan topologi jaringan",
      deadline: "30 Mei 2024 23:59",
      priority: "Tinggi",
    ),

    Task(
      title: "Tugas UI/UX",
      description: "Membuat desain aplikasi mobile",
      deadline: "18 Mei 2024 23:59",
      priority: "Rendah",
      isDone: true,
    ),
  ];

  String selectedFilter = "Semua";

  void addTask(Task task) {
    setState(() {
      taskList.add(task);
    });
  }

  void deleteTask(int index) {
    setState(() {
      taskList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Task> filteredTasks = taskList.where((task) {
      if (selectedFilter == "Belum Selesai") {
        return !task.isDone;
      }

      if (selectedFilter == "Selesai") {
        return task.isDone;
      }

      return true;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF5F3FF),

      drawer: Drawer(
        backgroundColor: const Color(0xffF5F3FF),

        child: Column(
          children: [
            Container(
              width: double.infinity,

              padding: const EdgeInsets.only(
                top: 60,
                left: 20,
                right: 20,
                bottom: 30,
              ),

              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff7C3AED), Color(0xffA78BFA)],

                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),

                  bottomRight: Radius.circular(30),
                ),
              ),

              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      border: Border.all(color: Colors.white, width: 2),
                    ),

                    child: const CircleAvatar(
                      radius: 42,
                      backgroundColor: Colors.white,

                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: Color(0xff7C3AED),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Dyah Amarruli",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "2400016071",

                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            buildDrawerItem(
              icon: Icons.home,
              title: "Home",

              onTap: () {
                Navigator.pop(context);
              },
            ),

            buildDrawerItem(
              icon: Icons.person,
              title: "Profil Mahasiswa",

              onTap: () {
                showDialog(
                  context: context,

                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      title: const Text("Profil Mahasiswa"),

                      content: const Column(
                        mainAxisSize: MainAxisSize.min,

                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text("👤 Nama : Dyah Amarruli"),

                          SizedBox(height: 8),

                          Text("🎓 NIM : 2400016071"),

                          SizedBox(height: 8),

                          Text("💻 Prodi : Sistem Informasi"),
                        ],
                      ),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: const Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              },
            ),

            buildDrawerItem(
              icon: Icons.info,
              title: "Tentang Aplikasi",

              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: "Reminder Tugas",
                  applicationVersion: "1.0",
                );
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: const Color(0xffF5F3FF),

        elevation: 0,

        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },

            icon: const Icon(Icons.menu, color: Colors.black),
          ),
        ),

        centerTitle: true,

        title: const Text(
          "Reminder Tugas",

          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),

        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: TaskSearchDelegate(taskList),
              );
            },

            icon: const Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff7C3AED),

        child: const Icon(Icons.add, color: Colors.white),

        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );

          if (result != null) {
            addTask(result);
          }
        },
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Halo, Mahasiswa!",

              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            Text(
              "Jangan lupa selesaikan tugas hari ini 💪",

              style: TextStyle(color: Colors.grey.shade700, fontSize: 15),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                filterButton("Semua"),

                const SizedBox(width: 10),

                filterButton("Belum Selesai"),

                const SizedBox(width: 10),

                filterButton("Selesai"),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: filteredTasks.length,

                itemBuilder: (context, index) {
                  final task = filteredTasks[index];

                  return GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(
                            task: task,
                            onDelete: () {
                              deleteTask(index);
                            },
                          ),
                        ),
                      );

                      setState(() {});
                    },

                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),

                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(18),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),

                            blurRadius: 10,

                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              border: Border.all(color: Colors.black),
                            ),

                            child: task.isDone
                                ? const Icon(
                                    Icons.check,
                                    size: 18,
                                    color: Color(0xff7C3AED),
                                  )
                                : null,
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  task.title,

                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,

                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(task.description),

                                const SizedBox(height: 8),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),

                                  decoration: BoxDecoration(
                                    color: task.priority == "Tinggi"
                                        ? Colors.red.shade100
                                        : task.priority == "Sedang"
                                        ? Colors.orange.shade100
                                        : Colors.green.shade100,

                                    borderRadius: BorderRadius.circular(20),
                                  ),

                                  child: Text(
                                    task.priority,

                                    style: TextStyle(
                                      fontSize: 12,

                                      color: task.priority == "Tinggi"
                                          ? Colors.red
                                          : task.priority == "Sedang"
                                          ? Colors.orange
                                          : Colors.green,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today, size: 14),

                                    const SizedBox(width: 6),

                                    Text(
                                      task.deadline,

                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const Icon(Icons.arrow_forward_ios, size: 18),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget filterButton(String title) {
    bool isSelected = selectedFilter == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = title;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),

        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff7C3AED) : Colors.white,

          borderRadius: BorderRadius.circular(10),

          border: Border.all(color: Colors.grey.shade300),
        ),

        child: Text(
          title,

          style: TextStyle(color: isSelected ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  Widget buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),

      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),

        tileColor: Colors.white,

        leading: Icon(icon, color: const Color(0xff7C3AED)),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),

        trailing: const Icon(Icons.arrow_forward_ios, size: 16),

        onTap: onTap,
      ),
    );
  }
}

class TaskSearchDelegate extends SearchDelegate {
  final List<Task> tasks;

  TaskSearchDelegate(this.tasks);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },

        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },

      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = tasks.where((task) {
      return task.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return ListView.builder(
      itemCount: results.length,

      itemBuilder: (context, index) {
        final task = results[index];

        return ListTile(
          title: Text(task.title),
          subtitle: Text(task.description),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return buildResults(context);
  }
}
