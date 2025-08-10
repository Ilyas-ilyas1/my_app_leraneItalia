import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: ItalianGame()));
}

class ItalianGame extends StatefulWidget {
  @override
  State<ItalianGame> createState() => _ItalianGameState();
}

class _ItalianGameState extends State<ItalianGame> {
  // 🟢 قائمة الجمل مع الإجابة والترجمة بالعربية
  List<Map<String, String>> questions = [
    {
      "phrase": "io ... un libro",
      "answer": "ho",
      "arabic": "أنا أملك كتابًا"
    },
    {
      "phrase": "tu ... una penna",
      "answer": "hai",
      "arabic": "أنت تملك قلماً"
    },
    {
      "phrase": "lui ... una casa",
      "answer": "ha",
      "arabic": "هو يملك بيتًا"
    },
    {
      "phrase": "lei ... una macchina",
      "answer": "ha",
      "arabic": "هي تملك سيارة"
    },
    {
      "phrase": "noi ... amici",
      "answer": "abbiamo",
      "arabic": "نحن لدينا أصدقاء"
    },
    {
      "phrase": "voi ... fame",
      "answer": "avete",
      "arabic": "أنتم جائعون"
    },
    {
      "phrase": "loro ... un cane",
      "answer": "hanno",
      "arabic": "هم يملكون كلبًا"
    },
    {
      "phrase": "tu ... un fratello",
      "answer": "hai",
      "arabic": "أنت لديك أخ"
    },
    {
      "phrase": "io ... una domanda",
      "answer": "ho",
      "arabic": "أنا لدي سؤال"
    },
    {
      "phrase": "loro ... tempo",
      "answer": "hanno",
      "arabic": "هم لديهم وقت"
    },
  ];

  int correct = 0; // ✅ عدد الإجابات الصحيحة
  int wrong = 0;   // ❌ عدد الأخطاء
  int currentIndex = 0; // مؤشر الجملة الحالية
  String userAnswer = ""; // الجواب الذي يكتبه المستخدم

  void resetGame() {
    setState(() {
      correct = 0;
      wrong = 0;
      currentIndex = 0;
      userAnswer = "";
      questions.shuffle(); // ترتيب عشوائي للجمل
    });
  }

  // ✅ التحقق من الجواب
  void checkAnswer() {
    String correctAnswer = questions[currentIndex]["answer"]!;
    if (userAnswer.trim().toLowerCase() == correctAnswer) {
      correct++;
    } else {
      wrong++;
    }

    if (wrong >= 3) {
      showEndDialog("❌ لقد أخطأت 3 مرات. أعد من البداية.");
      return;
    } else if (correct >= 10) {
      showEndDialog("🎉 أحسنت! أجبت على 10 جمل صحيحة.");
      return;
    }

    setState(() {
      currentIndex = (currentIndex + 1) % questions.length;
      userAnswer = "";
    });
  }

  // نافذة عند انتهاء اللعبة
  void showEndDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("النهاية"),
        content: Text(message),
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
  }

  @override
  void initState() {
    super.initState();
    questions.shuffle(); // ترتيب عشوائي في البداية
  }

  @override
  Widget build(BuildContext context) {
    String phrase = questions[currentIndex]["phrase"]!;
    String arabic = questions[currentIndex]["arabic"]!;

    return Scaffold(
      appBar: AppBar(
        title: Text("لعبة تصريف avere"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // ✅ عرض عدد الإجابات
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("✅ صحيحة: $correct", style: TextStyle(fontSize: 18)),
                Text("❌ خطأ: $wrong", style: TextStyle(fontSize: 18)),
              ],
            ),

            SizedBox(height: 40),

            // 🧠 عرض الجملة والترجمة
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phrase,
                  style: TextStyle(fontSize: 26),
                ),
                SizedBox(height: 10),
                Text(
                  "— $arabic",
                  style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                ),
              ],
            ),

            SizedBox(height: 30),

            // ✏️ حقل إدخال الجواب
            TextField(
              decoration: InputDecoration(
                hintText: "أدخل التصريف الصحيح (مثل: ho)",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => userAnswer = value,
              onSubmitted: (_) => checkAnswer(),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: checkAnswer,
              child: Text("تحقق من الجواب"),
            ),
          ],
        ),
      ),
    );
  }
}
