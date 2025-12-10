import 'package:flutter/material.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  final TextEditingController nameController = TextEditingController();

  List<Map<String, dynamic>> students = [];

  void addStudent() {
    if (nameController.text.isNotEmpty) {
      setState(() {
        students.add({"name": nameController.text, "present": false});
        nameController.clear();
      });
    }
  }

  void toggleStatus(int index) {
    setState(() {
      students[index]["present"] = !students[index]["present"];
    });
  }

  void deleteStudent(int index) {
    setState(() {
      students.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    int presentCount = students.where((s) => s["present"]).length;

    return Scaffold(
      appBar: AppBar(title: const Text("Attendance System"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Input Row
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      hintText: "Enter student name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: addStudent, child: const Text("Add")),
              ],
            ),

            const SizedBox(height: 20),

            /// Present Count
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              width: double.infinity,
              child: Text(
                "Total Present: $presentCount",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// List
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(students[index]["name"]),

                      subtitle: Text(
                        students[index]["present"] ? "Present" : "Absent",
                        style: TextStyle(
                          color: students[index]["present"]
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              students[index]["present"]
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: Colors.blue,
                            ),
                            onPressed: () => toggleStatus(index),
                          ),

                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteStudent(index),
                          ),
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
}
