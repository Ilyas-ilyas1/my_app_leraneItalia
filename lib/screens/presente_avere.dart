import 'package:flutter/material.dart';
import 'core.dart';
import 'presente_essere.dart';

class PresenteAvereScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final GameProgress progress;

  const PresenteAvereScreen({
    super.key,
    required this.onToggleTheme,
    required this.progress,
  });

  List<Map<String, String>> get _bank => [
{
  "phrase": "Io ___ sete.",
  "answer": "ho",
  "arabic": "أنا أشعر بالعطش",
  "parola_femminile": "sete",
  "parola_maschile": "-",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Io ho sete",
},
{
  "phrase": "Tu ___ paura.",
  "answer": "hai",
  "arabic": "أنت تشعر بالخوف",
  "parola_femminile": "paura",
  "parola_maschile": "-",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Tu hai paura",
},
{
  "phrase": "Lui ___ sonno.",
  "answer": "ha",
  "arabic": "هو يشعر بالنعاس",
  "parola_femminile": "-",
  "parola_maschile": "sonno",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Lui ha sonno",
},
{
  "phrase": "Lei ___ fretta.",
  "answer": "ha",
  "arabic": "هي في عجلة من أمرها",
  "parola_femminile": "fretta",
  "parola_maschile": "-",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Lei ha fretta",
},
{
  "phrase": "Noi ___ caldo.",
  "answer": "abbiamo",
  "arabic": "نحن نشعر بالحرارة",
  "parola_femminile": "-",
  "parola_maschile": "caldo",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Noi abbiamo caldo",
},
{
  "phrase": "Voi ___ freddo.",
  "answer": "avete",
  "arabic": "أنتم تشعرون بالبرد",
  "parola_femminile": "-",
  "parola_maschile": "freddo",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Voi avete freddo",
},
{
  "phrase": "Loro ___ ragione.",
  "answer": "hanno",
  "arabic": "هم على حق",
  "parola_femminile": "ragione",
  "parola_maschile": "-",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Loro hanno ragione",
},
{
  "phrase": "Io ___ bisogno di aiuto.",
  "answer": "ho",
  "arabic": "أنا بحاجة إلى مساعدة",
  "parola_femminile": "bisogno",
  "parola_maschile": "-",
  "plurale_femminile": "-",
  "plurale_maschile": "-",
  "la_sentenze": "Io ho bisogno di aiuto",
},
{
  "phrase": "Tu ___ tempo libero.",
  "answer": "hai",
  "arabic": "أنت لديك وقت فراغ",
  "parola_femminile": "-",
  "parola_maschile": "tempo",
  "plurale_femminile": "-",
  "plurale_maschile": "tempi",
  "la_sentenze": "Tu hai tempo libero",
},
{
  "phrase": "Lui ___ voglia di uscire.",
  "answer": "ha",
  "arabic": "هو لديه رغبة في الخروج",
  "parola_femminile": "voglia",
  "parola_maschile": "-",
  "plurale_femminile": "voglie",
  "plurale_maschile": "-",
  "la_sentenze": "Lui ha voglia di uscire",
},

];

  @override
  Widget build(BuildContext context) {
    return VerbQuizScreen(
      title: "Presente – AVERE",
      bank: _bank,
      progress: progress,
      onToggleTheme: onToggleTheme,
      milestones: {
        20: (ctx) => PresenteEssereScreen(
              onToggleTheme: onToggleTheme,
              progress: progress,
            ),
      },
    );
  }
}
