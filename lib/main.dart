import 'package:flutter/material.dart';

// ===== IMPORT CÁC BÀI =====
import 'bai1/lakes_page.dart';
import 'bai2/classroom_page.dart';
import 'bai3_1/travel_home_page.dart';
import 'bai3_2/hotel_list_page.dart' as bai3_2;
import 'bai4_1/color_changer_page.dart';
import 'bai4_2/counter_page.dart';
import 'bai4_3/countdown_page.dart';
import 'bai5_1/register_page.dart';
import 'bai5_2/login_page.dart' as bai5_2;
import 'bai6/pages/shop_home_page.dart' as bai6;
import 'bai7/pages/product_list_page.dart' as bai7;
import 'bai8/pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Projects',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const ClassroomHome(),
    );
  }
}

class ClassroomHome extends StatefulWidget {
  const ClassroomHome({super.key});

  @override
  State<ClassroomHome> createState() => _ClassroomHomeState();
}

class _ClassroomHomeState extends State<ClassroomHome> {
  int selectedLessonIndex = 0;
  int selectedVariantIndex = 0;
  Widget? _currentPage;

  final List<Map<String, dynamic>> lessons = [
    {
      "title": "Bài 1: Mô tả địa danh",
      "color": Colors.blue,
      "icon": Icons.landscape,
      "variants": [
        {
          "title": "Bài 1",
          "page": const LakesPage(),
        }
      ],
    },
    {
      "title": "Bài 2: Classroom UI",
      "color": Colors.green,
      "icon": Icons.school,
      "variants": [
        {
          "title": "Bài 2",
          "page": const ClassroomPage(),
        }
      ],
    },
    {
      "title": "Bài 3: Travel App",
      "color": Colors.orange,
      "icon": Icons.flight,
      "variants": [
        {
          "title": "Bài 3.1",
          "page": const TravelHomePage(),
        },
        {
          "title": "Bài 3.2",
          "page": const bai3_2.HotelListPage(),
        }
      ],
    },
    {
      "title": "Bài 4: State cơ bản",
      "color": Colors.purple,
      "icon": Icons.toggle_on,
      "variants": [
        {
          "title": "Bài 4.1 - Đổi màu",
          "page": const ColorChangerPage(),
        },
        {
          "title": "Bài 4.2 - Counter",
          "page": const CounterPage(),
        },
        {
          "title": "Bài 4.3 - Countdown",
          "page": const CountdownPage(),
        }
      ],
    },
    {
      "title": "Bài 5: Form đăng ký",
      "color": Colors.teal,
      "icon": Icons.person_add,
      "variants": [
        {
          "title": "Bài 5.1",
          "page": const RegisterPage(),
        },
        {
          "title": "Bài 5.2",
          "page": const bai5_2.LoginPage(),
        }
      ],
    },
    {
      "title": "Bài 6: Shopee FakeStore",
      "color": Colors.red,
      "icon": Icons.shopping_cart,
      "variants": [
        {
          "title": "Bài 6",
          "page": const bai6.ShopHomePage(),
        }
      ],
    },
    {
      "title": "Bài 7: Chi tiết sản phẩm",
      "color": Colors.pink,
      "icon": Icons.shopping_bag,
      "variants": [
        {
          "title": "Bài 7",
          "page": bai7.ProductListPage(),
        }
      ],
    },
    {
      "title": "Bài 8: Login API",
      "color": Colors.indigo,
      "icon": Icons.lock,
      "variants": [
        {
          "title": "Bài 8",
          "page": const LoginPage(),
        }
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    // Mặc định mở bài 1 variant 1
    _currentPage = lessons[0]["variants"][0]["page"];
  }

  void _selectLesson(int lessonIndex, [int variantIndex = 0]) {
    setState(() {
      selectedLessonIndex = lessonIndex;
      selectedVariantIndex = variantIndex;
      _currentPage = lessons[lessonIndex]["variants"][variantIndex]["page"];
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentLesson = lessons[selectedLessonIndex];
    final currentVariant = currentLesson["variants"][selectedVariantIndex];
    
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentLesson["title"],
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (currentLesson["variants"].length > 1)
              Text(
                currentVariant["title"],
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
          ],
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      body: _currentPage,
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      width: 300,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Flutter Vinh Drawer",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Tổng hợp bài tập",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Danh sách bài học
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: lessons.length,
              itemBuilder: (context, lessonIndex) {
                final lesson = lessons[lessonIndex];
                final variants = lesson["variants"] as List;
                
                return _buildLessonItem(lesson, lessonIndex, variants);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonItem(
    Map<String, dynamic> lesson, 
    int lessonIndex, 
    List<dynamic> variants
  ) {
    final isSelected = selectedLessonIndex == lessonIndex;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header bài học
        GestureDetector(
          onTap: () {
            // Nếu bài này đang chọn, không làm gì
            // Nếu chưa chọn, chọn variant đầu tiên
            if (!isSelected) {
              _selectLesson(lessonIndex, 0);
              Navigator.pop(context);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? lesson["color"].withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: lesson["color"],
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    lesson["icon"],
                    size: 18,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    lesson["title"],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected ? lesson["color"] : Colors.black87,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.expand_less,
                    color: lesson["color"],
                    size: 18,
                  ),
              ],
            ),
          ),
        ),

        // Danh sách variants (nếu có nhiều hơn 1)
        if (isSelected && variants.length > 1)
          Padding(
            padding: const EdgeInsets.only(left: 44, top: 4),
            child: Column(
              children: List.generate(
                variants.length,
                (variantIndex) {
                  final variant = variants[variantIndex];
                  final isVariantSelected = selectedVariantIndex == variantIndex;
                  
                  return GestureDetector(
                    onTap: () {
                      _selectLesson(lessonIndex, variantIndex);
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        color: isVariantSelected 
                            ? lesson["color"].withOpacity(0.15) 
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isVariantSelected 
                                  ? lesson["color"] 
                                  : Colors.grey.shade400,
                            ),
                          ),
                          Text(
                            variant["title"],
                            style: TextStyle(
                              fontSize: 14,
                              color: isVariantSelected 
                                  ? lesson["color"] 
                                  : Colors.grey.shade700,
                              fontWeight: isVariantSelected 
                                  ? FontWeight.w500 
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}