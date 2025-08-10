import 'package:flutter/material.dart';

void main() {
  runApp(MyApp()); // نبدأ التطبيق بـ MyApp
}

// هذا هو التطبيق الرئيسي
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ItalianGame(), // عند تشغيل التطبيق، نعرض واجهة ItalianGame
      debugShowCheckedModeBanner: false, // إخفاء شعار debug
    );
  }
}

// كلاس اللعبة (واجهة واحدة فقط) باستخدام StatelessWidget
class ItalianGame extends StatelessWidget {
  // ✅ متغيرات الحالة باستخدام ValueNotifier بدل StatefulWidget
  final ValueNotifier<int> correct = ValueNotifier<int>(0);       // عدد الصحيحة
  final ValueNotifier<int> wrong = ValueNotifier<int>(0);         // عدد الأخطاء
  final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);  // رقم السؤال
  final TextEditingController answerController = TextEditingController(); // حقل المستخدم

  // 🟢 الجمل الإيطالية مع الترجمة والجواب الصحيح
  final List<Map<String, String>> questions = [
    {"phrase": "io ... un libro", "answer": "ho", "arabic": "أنا أملك كتابًا"},
    {"phrase": "tu ... una penna", "answer": "hai", "arabic": "أنت تملك قلمًا"},
    {"phrase": "lui ... una casa", "answer": "ha", "arabic": "هو يملك بيتًا"},
    {"phrase": "lei ... una macchina", "answer": "ha", "arabic": "هي تملك سيارة"},
    {"phrase": "noi ... amici", "answer": "abbiamo", "arabic": "نحن لدينا أصدقاء"},
    {"phrase": "voi ... fame", "answer": "avete", "arabic": "أنتم جائعون"},
    {"phrase": "loro ... un cane", "answer": "hanno", "arabic": "هم يملكون كلبًا"},
    {"phrase": "tu ... un fratello", "answer": "hai", "arabic": "أنت لديك أخ"},
    {"phrase": "io ... una domanda", "answer": "ho", "arabic": "أنا لدي سؤال"},
    {"phrase": "loro ... tempo", "answer": "hanno", "arabic": "هم لديهم وقت"},
  ];

  // 🔁 عند تشغيل اللعبة يتم خلط الأسئلة
  ItalianGame({super.key}) {
    questions.shuffle();
  }

  // ✅ دالة التحقق من الجواب
  void checkAnswer(BuildContext context) {
    String user = answerController.text.trim().toLowerCase(); // نحصل على الجواب من المستخدم
    String correctAns = questions[currentIndex.value]["answer"]!;

    if (user == correctAns) {
      correct.value++; // إذا الجواب صحيح نزيد الصحيح
    } else {
      wrong.value++; // إذا خطأ نزيد الأخطاء
    }

    if (wrong.value >= 3) {
      // إذا أخطأ 3 مرات نظهر رسالة ونعيد
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("❌ نهاية الجولة"),
          content: Text("لقد أخطأت 3 مرات. سيتم إعادة البدء."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                resetGame();
              },
              child: Text("إعادة"),
            )
          ],
        ),
      );
    } else if (correct.value >= 10) {
      // إذا أجاب على 10 صحيحة ننهي المستوى
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("🎉 تهانينا"),
          content: Text("لقد أجبت على 10 جمل صحيحة!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                resetGame();
              },
              child: Text("مستوى جديد"),
            )
          ],
        ),
      );
    } else {
      // ننتقل للسؤال التالي
      currentIndex.value = (currentIndex.value + 1) % questions.length;
    }

    answerController.clear(); // مسح الحقل
  }

  // 🔄 إعادة تشغيل اللعبة من جديد
  void resetGame() {
    correct.value = 0;
    wrong.value = 0;
    currentIndex.value = 0;
    questions.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("لعبة avere"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // ✅ عرض عدد الصحيحة والخطأ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ValueListenableBuilder<int>(
                  valueListenable: correct,
                  builder: (_, value, __) =>
                      Text("✅ صحيحة: $value", style: TextStyle(fontSize: 18)),
                ),
                ValueListenableBuilder<int>(
                  valueListenable: wrong,
                  builder: (_, value, __) =>
                      Text("❌ خطأ: $value", style: TextStyle(fontSize: 18)),
                ),
              ],
            ),

            SizedBox(height: 40),

            // 📄 عرض الجملة والترجمة
            ValueListenableBuilder<int>(
              valueListenable: currentIndex,
              builder: (_, index, __) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      questions[index]["phrase"]!,
                      style: TextStyle(fontSize: 26),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "— ${questions[index]["arabic"]}",
                      style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                    ),
                  ],
                );
              },
            ),

            SizedBox(height: 30),

            // ✏️ حقل إدخال الجواب
            TextField(
              controller: answerController,
              decoration: InputDecoration(
                hintText: "أدخل التصريف الصحيح (مثلاً: ho)",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => checkAnswer(context),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => checkAnswer(context),
              child: Text("تحقق من الجواب"),
            ),
          ],
        ),
      ),
    );
  }
}
