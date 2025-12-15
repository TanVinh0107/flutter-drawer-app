import 'package:flutter/material.dart';

class ClassroomPage extends StatelessWidget {
  const ClassroomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 2 - Danh sách môn học"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: const [
          CourseCard(
            title: "XML và ứng dụng - Nhóm 1",
            code: "2025-2026.1.TIN4583.001",
            students: "58 học viên",
            imageUrl: "https://picsum.photos/id/1015/800/400",
          ),
          CourseCard(
            title: "Lập trình ứng dụng cho các t...",
            code: "2025-2026.1.TIN4403.006",
            students: "55 học viên",
            imageUrl: "https://picsum.photos/id/1025/800/400",
          ),
          CourseCard(
            title: "Lập trình ứng dụng cho các t...",
            code: "2025-2026.1.TIN4403.005",
            students: "52 học viên",
            imageUrl: "https://picsum.photos/id/1035/800/400",
          ),
          CourseCard(
            title: "Lập trình ứng dụng cho các t...",
            code: "2025-2026.1.TIN4403.004",
            students: "50 học viên",
            imageUrl: "https://picsum.photos/id/1045/800/400",
          ),
          CourseCard(
            title: "Lập trình ứng dụng cho các t...",
            code: "2025-2026.1.TIN4403.003",
            students: "48 học viên",
            imageUrl: "https://picsum.photos/id/1055/800/400",
          ),
        ],
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String title;
  final String code;
  final String students;
  final String imageUrl;

  const CourseCard({
    super.key,
    required this.title,
    required this.code,
    required this.students,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Image.network(
            imageUrl,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.6),
                  Colors.black.withOpacity(0.2),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  code,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  students,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
