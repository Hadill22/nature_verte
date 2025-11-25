import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/user_model.dart';
import '../../presentation/providers/user_provider.dart';

class WasteSortingGame extends StatefulWidget {
  @override
  _WasteSortingGameState createState() => _WasteSortingGameState();
}

class _WasteSortingGameState extends State<WasteSortingGame> {
  List<Map<String, dynamic>> _wasteItems = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _gameCompleted = false;

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    _wasteItems = [
      {
        'name': 'زجاجة بلاستيكية',
        'type': 'plastic',
        'image': 'plastic_bottle',
        'correctBin': 'yellow'
      },
      {
        'name': 'علبة معدنية',
        'type': 'metal',
        'image': 'can',
        'correctBin': 'yellow'
      },
      {
        'name': 'ورقة',
        'type': 'paper',
        'image': 'paper',
        'correctBin': 'yellow'
      },
      {
        'name': 'زجاج',
        'type': 'glass',
        'image': 'glass',
        'correctBin': 'green'
      },
      {
        'name': 'قشرة موز',
        'type': 'organic',
        'image': 'banana_peel',
        'correctBin': 'brown'
      },
    ];
    _wasteItems.shuffle();
  }

  void _handleBinSelection(String binColor) {
    if (_gameCompleted) return;

    final currentItem = _wasteItems[_currentIndex];
    bool isCorrect = binColor == currentItem['correctBin'];

    setState(() {
      if (isCorrect) {
        _score += 10;
        Provider.of<UserProvider>(context, listen: false).updateUserPoints(10);
      }

      _currentIndex++;

      if (_currentIndex >= _wasteItems.length) {
        _gameCompleted = true;
        Provider.of<UserProvider>(context, listen: false).collectTrash();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_gameCompleted) {
      return _buildGameCompleted();
    }

    if (_wasteItems.isEmpty || _currentIndex >= _wasteItems.length) {
      return _buildGameCompleted();
    }

    final currentItem = _wasteItems[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: Text('♻️ فرز النفايات'),
        backgroundColor: Colors.orange,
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
                  Text('${_currentIndex + 1}/${_wasteItems.length}'),
                ],
              ),
              SizedBox(height: 30),

              // Déchet actuel
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.5),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.delete,
                        size: 80,
                        color: Colors.orange,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      currentItem['name'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'أين تضع هذا النوع من النفايات؟',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),

              // Poubelles
              Container(
                height: 150,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildBin('🟢', 'الزجاج', 'green', Colors.green),
                    _buildBin('🟡', 'البلاستيك', 'yellow', Colors.yellow[700]!),
                    _buildBin('🟤', 'العضوي', 'brown', Colors.brown),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBin(String emoji, String label, String binColor, Color color) {
    return GestureDetector(
      onTap: () => _handleBinSelection(binColor),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Center(
              child: Text(
                emoji,
                style: TextStyle(fontSize: 30),
              ),
            ),
          ),
          SizedBox(height: 5),
          Text(
            label,
            style: TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildGameCompleted() {
    return Scaffold(
      backgroundColor: Colors.green[50],
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.celebration, size: 80, color: Colors.green),
                SizedBox(height: 20),
                Text(
                  'أحسنت! 🎉',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  'لقد جمعت $_score نقطة',
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('العودة إلى القائمة'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}