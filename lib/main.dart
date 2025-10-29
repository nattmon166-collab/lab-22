import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const PetInfoApp());
}

class PetInfoApp extends StatelessWidget {
  const PetInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Info App',
      // ================== ส่วนที่แก้ไข ==================
      theme: ThemeData(
        // เปลี่ยนจากการใช้ textTheme มาใช้ fontFamily แทน
        // ซึ่งเป็นวิธีที่ทันสมัยและแน่นอนกว่า
        fontFamily: GoogleFonts.prompt().fontFamily,
      ),
      // ================== สิ้นสุดส่วนที่แก้ไข ==================
      debugShowCheckedModeBanner: false,
      home: const PetInfoPage(),
    );
  }
}

class PetInfoPage extends StatefulWidget {
  const PetInfoPage({super.key});

  @override
  State<PetInfoPage> createState() => _PetInfoPageState();
}

class _PetInfoPageState extends State<PetInfoPage> {
  final TextEditingController nameController = TextEditingController();
  String? petType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ไม่จำเป็นต้องเรียก GoogleFonts.prompt ที่นี่แล้ว เพราะเราตั้งเป็น Theme หลักไปแล้ว
        // แต่ถ้าต้องการ style ที่แตกต่าง เช่น ตัวหนา ก็ยังสามารถเรียกใช้ได้
        title: Text(
          '🐾 Pet Info App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                'https://cdn-icons-png.flaticon.com/512/616/616408.png',
                width: 120,
                height: 120,
              ),
            ),
            const SizedBox(height: 25),

            Text(
              'ชื่อสัตว์เลี้ยงของคุณ:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 5),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: 'กรอกชื่อสัตว์เลี้ยง...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'ประเภทสัตว์เลี้ยง:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 5),
            DropdownButtonFormField<String>(
              value: petType,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              hint: Text('เลือกประเภท'),
              items: ['แมว', 'สุนัข', 'นก', 'ปลา']
                  .map((type) => DropdownMenuItem<String>(
                        value: type,
                        child: Text(type),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  petType = value;
                });
              },
            ),
            const SizedBox(height: 30),

            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: Text(
                  'บันทึกข้อมูล',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  if (nameController.text.isEmpty || petType == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
                        backgroundColor: Colors.redAccent,
                      ),
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('บันทึกสำเร็จ!',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        content: Text(
                          'ชื่อ: ${nameController.text}\nประเภท: $petType',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('ตกลง'),
                          )
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}