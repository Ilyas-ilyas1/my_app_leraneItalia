// lib/core.dart
import 'dart:math';
import 'package:flutter/material.dart';

/// ✅ حالة تقدّم مشتركة بين كل الصفحات
class GameProgress {
  int correctTotal = 0; // يبقى ثابت عبر كل المستويات
  int wrongTotal = 0; // إجمالي للأخطاء (للعرض إن أردت)
}

/// 🧠 شاشة عامّة قابلة لإعادة الاستخدام لكل المستويات.
class VerbQuizScreen extends StatefulWidget {
  final String title;
  final List<Map<String, String>> bank;
  final GameProgress progress;
  final VoidCallback onToggleTheme;

  /// milestones: خريطة من العتبة (مثلاً 20،40،...) إلى WidgetBuilder لصفحة الانتقال
  final Map<int, WidgetBuilder> milestones;

  /// حدّ الأخطاء داخل الصفحة الواحدة قبل إعادة المستوى
  final int perLevelWrongLimit;

  /// 🛑 Sudden death: إذا وصل correctTotal لهذه العتبة ثم حصل خطأ بعدها ⇒ تصفير كامل
  final int? suddenDeathThreshold;

  const VerbQuizScreen({
    super.key,
    required this.title,
    required this.bank,
    required this.progress,
    required this.onToggleTheme,
    required this.milestones,
    this.perLevelWrongLimit = 10,
    this.suddenDeathThreshold, // ← كانت ناقصة
  });

  @override
  State<VerbQuizScreen> createState() => _VerbQuizScreenState();
}

class _VerbQuizScreenState extends State<VerbQuizScreen> {
  final _rng = Random();
  final TextEditingController controller = TextEditingController();

  late List<Map<String, String>> _deck;
  int index = 0; // مؤشر السؤال الحالي ضمن الرزمة
  int wrongLevel = 0; // أخطاء هذا المستوى فقط
  String userInput = ""; // إدخال المستخدم

  // تغذية راجعة
  String feedbackType = ""; // "correct" | "wrong" | ""
  String feedbackUserInput = "";
  String feedbackCorrectSentence = "";

  // لتفادي تكرار إطلاق نفس العتبة أكثر من مرة
  final Set<int> _firedMilestones = {};

  @override
  void initState() {
    super.initState();
    _reshuffle();
  }

  void _reshuffle() {
    _deck = List<Map<String, String>>.from(widget.bank)..shuffle(_rng);
    index = 0;
    userInput = "";
    feedbackType = "";
    feedbackUserInput = "";
    feedbackCorrectSentence = "";
    controller.clear();
    setState(() {});
  }

  // مقارنة صارمة (trim + lowercase)
  bool _eq(String a, String b) {
    String n(String s) => s.trim().toLowerCase();
    return n(a) == n(b);
  }

  void _hardResetAfterSuddenDeath() {
    // تصفير كلي
    widget.progress.correctTotal = 0;
    widget.progress.wrongTotal = 0;
    wrongLevel = 0;
    _firedMilestones.clear(); // إعادة تفعيل العتبات من جديد
    _reshuffle();
  }

  void _checkAnswer() {
    final q = _deck[index];
    final typed = userInput.trim();
    final ans = q["answer"]!;

    if (_eq(typed, ans)) {
      widget.progress.correctTotal++; // ✅ إجمالي الصحيحة
      feedbackType = "correct";
      feedbackUserInput = "";
      feedbackCorrectSentence = "";
      _checkMilestones();
    } else {
      // 🛑 Sudden death: لو تعدّينا/وصلنا للعتبة ثم حصل خطأ ⇒ Reset كلي
      if (widget.suddenDeathThreshold != null &&
          widget.progress.correctTotal >= widget.suddenDeathThreshold!) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Reset"),
            content: Text(
              "خطأ بعد بلوغ ${widget.suddenDeathThreshold} إجابات صحيحة.\n"
              "سيتم تصفير العداد والبدء من جديد.",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _hardResetAfterSuddenDeath();
                },
                child: const Text("حسنًا"),
              ),
            ],
          ),
        );
        return; // لا نكمل أي تحديثات أخرى
      }

      widget.progress.wrongTotal++; // ❌ إجمالي الخاطئة (للعرض)
      wrongLevel++; // ❌ أخطاء هذا المستوى
      feedbackType = "wrong";
      feedbackUserInput = typed;
      feedbackCorrectSentence = q["la_sentenze"] ?? "";
      _checkLevelFailure();
    }

    // التالي أو إعادة خلط الرزمة
    setState(() {
      if (index < _deck.length - 1) {
        index++;
      } else {
        _reshuffle(); // خلط فقط، بدون تصفير أي عدّاد عام
      }
      userInput = "";
      controller.clear();
    });
  }

  void _checkLevelFailure() {
    if (wrongLevel >= widget.perLevelWrongLimit) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Attenzione"),
          content: Text(
            "❌ Hai fatto ${widget.perLevelWrongLimit} errori in questo livello.\n"
            "🔁 Riproviamo lo stesso livello.\n\n"
            "✅ CORRETTE totali rimangono: ${widget.progress.correctTotal}",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                wrongLevel = 0; // نصفر أخطاء هذا المستوى فقط
                _reshuffle(); // نعيد خلط الأسئلة
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  void _checkMilestones() {
    if (widget.milestones.isEmpty) return;

    // نمرّ على العتبات بترتيب تصاعدي
    final targets = widget.milestones.keys.toList()..sort();
    for (final t in targets) {
      if (widget.progress.correctTotal >= t && !_firedMilestones.contains(t)) {
        _firedMilestones.add(t);
        final builder = widget.milestones[t]!;
        Future.microtask(() {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: builder),
          );
        });
        break; // نوقف بعد أول انتقال
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _deck[index];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.onToggleTheme,
            tooltip: "Toggle theme",
          ),
          IconButton(
            onPressed: _reshuffle, // خلط فقط
            icon: const Icon(Icons.refresh),
            tooltip: "Rimescola",
          ),
        ],
      ),
      body: SingleChildScrollView(physics: BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // عدّادات
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "✅ Correct : ${widget.progress.correctTotal}",
                      style: TextStyle(fontSize: 18, color: Colors.green[800]),
                    ),
                    Text(
                      "❌ Wrong : $wrongLevel",
                      style: TextStyle(fontSize: 18, color: Colors.red[800]),
                    ),
                  ],
                ),

                if (widget.suddenDeathThreshold != null)
                  Text("🛑 Sudden death: ${widget.suddenDeathThreshold}"),
              ],
            ),
            const SizedBox(height: 20),

            // العربية + الجملة
            Text(
              q["arabic"] ?? "",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              q["phrase"] ?? "",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),

            // معلومات لغوية مختصرة (يمكن تخصيصها حسب الصفحة)
            Column(
             // crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  alignment: Alignment.bottomRight,
                  width: double.infinity,
                  color: Colors.blue,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text.rich(
                        
                        TextSpan(
                          
                          children: [
                            
                            const TextSpan(text: "parola femminile: "),
                            TextSpan(text: "${q["parola_femminile"]}\n"),
                            const TextSpan(text: "plurale femminile: "),
                            TextSpan(text: "${q["plurale_femminile"]}\n"),
                            const TextSpan(text: "parola maschile: "),
                            TextSpan(text: "${q["parola_maschile"]}\n"),
                            const TextSpan(text: "plurale maschile: "),
                            TextSpan(text: "${q["plurale_maschile"]}"),
                          ],
                        ),
                        style: TextStyle(fontSize: 22),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // الإدخال
            TextField(
              controller: controller,
              textAlign: TextAlign.center,
              autocorrect: false,
              enableSuggestions: false,
              onChanged: (v) => userInput = v,
              onSubmitted: (_) => _checkAnswer(),
              decoration: const InputDecoration(
                hintText: "اكتب التصريف الصحيح للفعل حسب الصفحة",
                border: OutlineInputBorder(),
              ),
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 14),

            // نتيجة
            if (feedbackType.isNotEmpty) ...[
              if (feedbackType == "correct")
                const Text(
                  "✅ Corretto",
                  style: TextStyle(color: Colors.green, fontSize: 18),
                  textAlign: TextAlign.center,
                )
              else ...[
                Text(
                  "❌ Sbagliato – ❌ $feedbackUserInput",
                  style: const TextStyle(color: Colors.red, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  "✔️ Corretto: $feedbackCorrectSentence",
                  style: const TextStyle(color: Colors.green, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ],
            ],

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _checkAnswer,
              child: const Text("Controlla"),
            ),
          ],
        ),
      ),
    );
  }
}
