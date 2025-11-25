import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/user_model.dart';
import '../../presentation/providers/user_provider.dart';

class PlanetProtectionGame extends StatefulWidget {
  @override
  _PlanetProtectionGameState createState() => _PlanetProtectionGameState();
}

class _PlanetProtectionGameState extends State<PlanetProtectionGame> {
  int _score = 0;
  int _currentQuestion = 0;
  bool _quizCompleted = false;

  final List<Map<String, dynamic>> _quizQuestions = [
    {
      'question': 'ماذا تفعل لتوفير الطاقة؟',
      'options': [
        {'text': 'أترك الأنوار مفتوحة', 'correct': false},
        {'text': 'أطفئ الأنوار عندما لا أحتاجها', 'correct': true},
        {'text': 'أشغل كل الأجهزة', 'correct': false},
      ]
    },
    {
      'question': 'كيف تحافظ على الماء؟',
      'options': [
        {'text': 'أفتح الصنبور بقوة', 'correct': false},
        {'text': 'أستخدم الكمية التي أحتاجها فقط', 'correct': true},
        {'text': 'أترك الماء يجري', 'correct': false},
      ]
    },
    {
      'question': 'ماذا تفعل بالبلاستيك؟',
      'options': [
        {'text': 'أرميه في الأرض', 'correct': false},
        {'text': 'أضعه في سلة إعادة التدوير', 'correct': true},
        {'text': 'أحرقه', 'correct': false},
      ]
    },
  ];

  void _answerQuestion(bool isCorrect) {
    setState(() {
      if (isCorrect) {
        _score += 10;
        Provider.of<UserProvider>(context, listen: false).updateUserPoints(10);
      }

      _currentQuestion++;

      if (_currentQuestion >= _quizQuestions.length) {
        _quizCompleted = true;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestion = 0;
      _score = 0;
      _quizCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_quizCompleted) {
      return _buildQuizCompleted();
    }

    if (_currentQuestion >= _quizQuestions.length) {
      return _buildQuizCompleted();
    }

    final currentQuestion = _quizQuestions[_currentQuestion];

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: Text('🛡️ حماية الكوكب'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // Score et progression
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('النقاط: $_score', style: TextStyle(fontSize: 18)),
                  Text('${_currentQuestion + 1}/${_quizQuestions.length}'),
                ],
              ),
              SizedBox(height: 30),

              // Question
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.public, size: 80, color: Colors.blue),
                    SizedBox(height: 20),
                    Text(
                      currentQuestion['question'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),

              // Options
              Expanded(
                child: ListView.builder(
                  itemCount: currentQuestion['options'].length,
                  itemBuilder: (context, index) {
                    final option = currentQuestion['options'][index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(
                          option['text'],
                          textAlign: TextAlign.right,
                          style: TextStyle(fontSize: 16),
                        ),
                        trailing: Icon(
                          option['correct'] ? Icons.eco : Icons.warning,
                          color: option['correct'] ? Colors.green : Colors.orange,
                        ),
                        onTap: () => _answerQuestion(option['correct']),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuizCompleted() {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.celebration, size: 80, color: Colors.blue),
                SizedBox(height: 20),
                Text(
                  'تهانينا! 🌍',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  'أنت الآن بطل حماية الكوكب',
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(height: 10),
                Text(
                  'لقد جمعت $_score نقطة',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: _restartQuiz,
                      child: Text('إعادة الاختبار'),
                    ),
                    SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('العودة'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}