import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(TechQuoteApp());
}

class TechQuoteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: QuotePage(),
    );
  }
}

class QuotePage extends StatefulWidget {
  @override
  _QuotePageState createState() => _QuotePageState();
}

class _QuotePageState extends State<QuotePage> {
  // قائمة الاقتباسات التقنية
  final List<Map<String, String>> quotes = [
    {"text": "التكنولوجيا خادم مفيد، لكنها سيد خطير.", "author": "كريستيان لويس"},
    {"text": "البرمجة لا تتعلق بما تعرفه، بل بما يمكنك اكتشافه.", "author": "كريس هورتون"},
    {"text": "أفضل طريقة للتنبؤ بالمستقبل هي اختراعه.", "author": "ألان كاي"},
    {"text": "الذكاء هو القدرة على التكيف مع التغيير.", "author": "ستيفن هوكينج"},
    {"text": "البساطة هي نهاية التعقيد.", "author": "ستيف جوبز"}
  ];

  int currentIndex = 0;

  void changeQuote() {
    setState(() {
      currentIndex = Random().nextInt(quotes.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212), // خلفية سوداء فاخرة
      appBar: AppBar(
        title: Text('TechQuotes 🤖', style: TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.format_quote, size: 60, color: Colors.cyanAccent),
            SizedBox(height: 20),
            Text(
              quotes[currentIndex]["text"]!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500, height: 1.5),
            ),
            SizedBox(height: 15),
            Text(
              "- ${quotes[currentIndex]["author"]!}",
              style: TextStyle(fontSize: 16, color: Colors.grey, fontStyle: FontStyle.italic),
            ),
            SizedBox(height: 60),
            ElevatedButton.icon(
              onPressed: changeQuote,
              icon: Icon(Icons.refresh, color: Colors.black),
              label: Text("اقتباس جديد", style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
