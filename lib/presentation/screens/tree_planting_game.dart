import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../../data/models/user_model.dart';
import '../../presentation/providers/user_provider.dart';

class TreePlantingGame extends StatefulWidget {
  @override
  _TreePlantingGameState createState() => _TreePlantingGameState();
}

class _TreePlantingGameState extends State<TreePlantingGame>
    with SingleTickerProviderStateMixin {

  int _treesPlanted = 0;
  int _currentStep = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;

  String _selectedTree = '🌳'; // Arbre par défaut
  double _treeGrowth = 0.0;

  final List<Map<String, dynamic>> _treeTypes = [
    {'emoji': '🌳', 'name': 'شجرة عادية', 'growthTime': 1.0},
    {'emoji': '🌲', 'name': 'شجرة صنوبر', 'growthTime': 1.2},
    {'emoji': '🌴', 'name': 'شجرة نخيل', 'growthTime': 1.5},
    {'emoji': '🎄', 'name': 'شجرة عيد', 'growthTime': 0.8},
  ];

  final List<Map<String, dynamic>> _plantingSteps = [
    {
      'step': 'اختر شجرة',
      'emoji': '🌱',
      'tooltip': 'انقر لاختيار الشجرة',
      'animation': 'choice'
    },
    {
      'step': 'احفر حفرة',
      'emoji': '⛏️',
      'tooltip': 'انقر لتحفر',
      'animation': 'dig'
    },
    {
      'step': 'ضع الشجرة',
      'emoji': '🪴',
      'tooltip': 'انقر لوضع الشجرة',
      'animation': 'plant'
    },
    {
      'step': 'غطي بالتربة',
      'emoji': '🪣',
      'tooltip': 'انقر لتغطية بالتربة',
      'animation': 'cover'
    },
    {
      'step': 'اسقي الشجرة',
      'emoji': '💧',
      'tooltip': 'انقر للري',
      'animation': 'water'
    },
    {
      'step': 'شاهد نموها',
      'emoji': '🌞',
      'tooltip': 'انقر لمشاهدة النمو',
      'animation': 'grow'
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.elasticOut)
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeIn)
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0.0, 1.0),
      end: Offset(0.0, 0.0),
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));
  }

  void _completeStep() {
    setState(() {
      if (_currentStep == 0) {
        // Étape de sélection d'arbre - on ne passe pas directement
        return;
      }

      _currentStep++;
    });

    _animationController.reset();
    _animationController.forward();

    if (_currentStep == 5) { // Étape de croissance
      _startTreeGrowth();
    }

    if (_currentStep >= _plantingSteps.length) {
      _finishPlanting();
    }
  }

  void _startTreeGrowth() {
    // Animation de croissance progressive
    _animationController.duration = Duration(seconds: 3);
    _animationController.forward();

    // Mise à jour progressive de la taille
    _animationController.addListener(() {
      setState(() {
        _treeGrowth = _animationController.value;
      });
    });
  }

  void _selectTree(String treeEmoji) {
    setState(() {
      _selectedTree = treeEmoji;
      _currentStep = 1; // Passer à l'étape suivante après la sélection
    });
    _animationController.forward();
  }

  void _finishPlanting() {
    setState(() {
      _treesPlanted++;
      _currentStep = 0;
      _treeGrowth = 0.0;
    });

    Provider.of<UserProvider>(context, listen: false).plantTree();
    _animationController.reset();

    // Confetti animation
    _showSuccessAnimation();
  }

  void _showSuccessAnimation() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '🎉 أحسنت!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                'لقد زرعت شجرة جديدة بنجاح!',
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('متابعة'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTreeSelection() {
    return SlideTransition(
      position: _slideAnimation,
      child: Column(
        children: [
          Text(
            'اختر الشجرة التي تريد زراعتها',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            children: _treeTypes.map((tree) {
              return GestureDetector(
                onTap: () => _selectTree(tree['emoji']),
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: _selectedTree == tree['emoji'] ? Colors.green[100] : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: _selectedTree == tree['emoji'] ? Colors.green : Colors.grey[300]!,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(tree['emoji'], style: TextStyle(fontSize: 40)),
                      SizedBox(height: 5),
                      Text(tree['name'], style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPlantingArea() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.lightBlue[100]!, Colors.green[100]!],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.brown),
      ),
      child: Stack(
        children: [
          // Ciel avec nuages animés
          _buildAnimatedSky(),

          // Sol
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.brown[300]!, Colors.brown[600]!],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
            ),
          ),

          // Arbre avec animation de croissance
          if (_currentStep >= 2)
            Positioned(
              bottom: 80,
              left: 0,
              right: 0,
              child: Center(
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: AnimatedContainer(
                    duration: Duration(seconds: 2),
                    child: Text(
                      _selectedTree,
                      style: TextStyle(
                        fontSize: 40 + (_treeGrowth * 60), // Croissance de 40 à 100
                        shadows: [
                          Shadow(
                            blurRadius: 10,
                            color: Colors.black.withOpacity(0.3),
                            offset: Offset(2, 2),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // Élément interactif actuel
          if (_currentStep > 0 && _currentStep < _plantingSteps.length)
            Center(
              child: FadeTransition(
                opacity: _opacityAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_currentStep != 5) // Ne pas montrer l'élément interactif pendant la croissance
                      GestureDetector(
                        onTap: _completeStep,
                        child: Tooltip(
                          message: _plantingSteps[_currentStep]['tooltip'],
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Text(
                              _plantingSteps[_currentStep]['emoji'],
                              style: TextStyle(fontSize: 40),
                            ),
                          ),
                        ),
                      ),
                    SizedBox(height: 20),
                    Text(
                      _plantingSteps[_currentStep]['step'],
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAnimatedSky() {
    return Positioned.fill(
      child: AnimatedContainer(
        duration: Duration(seconds: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue[100]!,
              Colors.lightBlue[100]!,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Nuages animés
            Positioned(
              top: 30,
              left: -50,
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(sin(DateTime.now().millisecond / 1000) * 10, 0),
                    child: Text('☁️', style: TextStyle(fontSize: 40)),
                  );
                },
              ),
            ),
            Positioned(
              top: 50,
              right: 20,
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(cos(DateTime.now().millisecond / 800) * 8, 0),
                    child: Text('☁️', style: TextStyle(fontSize: 30)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: Text('🌳 زراعة الأشجار'),
        backgroundColor: Colors.green,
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
              // Informations
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoItem('الأشجار', _treesPlanted.toString(), Icons.park),
                      _buildInfoItem('الخطوة', '${_currentStep + 1}/${_plantingSteps.length}', Icons.list),
                      _buildInfoItem('النمو', '${(_treeGrowth * 100).toInt()}%', Icons.trending_up),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Zone de plantation
              Expanded(
                flex: 2,
                child: AnimatedSwitcher(
                  duration: Duration(milliseconds: 500),
                  child: _currentStep == 0
                      ? _buildTreeSelection()
                      : _buildPlantingArea(),
                ),
              ),

              SizedBox(height: 20),

              // Barre de progression
              LinearProgressIndicator(
                value: _currentStep / (_plantingSteps.length - 1),
                backgroundColor: Colors.grey[300],
                color: Colors.green,
                minHeight: 10,
                borderRadius: BorderRadius.circular(10),
              ),

              SizedBox(height: 20),

              // Étapes de plantation
              Container(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _plantingSteps.length,
                  itemBuilder: (context, index) {
                    final step = _plantingSteps[index];
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: index <= _currentStep ? Colors.green : Colors.grey[300],
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: index == _currentStep ? [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.5),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          )
                        ] : [],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(step['emoji'], style: TextStyle(fontSize: 20)),
                          SizedBox(height: 5),
                          Text(
                            step['step'],
                            style: TextStyle(
                              color: index <= _currentStep ? Colors.white : Colors.black,
                              fontSize: 12,
                            ),
                          ),
                        ],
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

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.green, size: 30),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12)),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}