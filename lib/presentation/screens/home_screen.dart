import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/user_model.dart';
import '../../presentation/providers/user_provider.dart';
import 'eco_chatbot_screen.dart';
import 'waste_sorting_game.dart';
import 'tree_planting_game.dart';
import 'planet_protection_game.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).currentUser;

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: Text(
          'الطبيعة الخضراء',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue[700],
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            _showMenu(context);
          },
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.blue[50]!,
                Colors.lightBlue[100]!,
              ],
            ),
          ),
          child: Column(
            children: [
              // Carte utilisateur
              _buildUserCard(user),
              SizedBox(height: 20),

              // Titre des activités
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'اختر نشاطك البيئي',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
              ),
              SizedBox(height: 10),

              // Grille des jeux
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    children: [
                      // Jeu de tri des déchets
                      _buildGameCard(
                        '♻️ فرز النفايات',
                        'تعلم إعادة التدوير',
                        Icons.delete,
                        Colors.orange,
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => WasteSortingGame(),
                            ),
                          );
                        },
                      ),

                      // Jeu de plantation d'arbres
                      _buildGameCard(
                        '🌳 زراعة الأشجار',
                        'ازرع شجرة افتراضية',
                        Icons.park,
                        Colors.green,
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TreePlantingGame(),
                            ),
                          );
                        },
                      ),

                      // Jeu de protection de la planète
                      _buildGameCard(
                        '🛡️ حماية الكوكب',
                        'تعلم حماية البيئة',
                        Icons.public,
                        Colors.blue,
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PlanetProtectionGame(),
                            ),
                          );
                        },
                      ),

                      // Chatbot écologique
                      _buildGameCard(
                        '🤖 المساعد البيئي',
                        'اسأل عن البيئة',
                        Icons.chat,
                        Colors.purple,
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EcoChatbotScreen(),
                            ),
                          );
                        },
                      ),

                      // Statistiques
                      _buildGameCard(
                        '📊 إحصائياتي',
                        'شاهد تقدمك',
                        Icons.leaderboard,
                        Colors.amber,
                            () {
                          _showStatistics(context, user);
                        },
                      ),

                      // Plus de jeux
                      _buildGameCard(
                        '🎮 المزيد',
                        'ألعاب قادمة',
                        Icons.more_horiz,
                        Colors.grey,
                            () {
                          _showComingSoon(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Footer
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'معاً لحماية البيئة 🌍',
                  style: TextStyle(
                    color: Colors.lightGreenAccent[600],
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Carte utilisateur
  Widget _buildUserCard(UserModel? user) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.eco,
              color: Colors.blue[700],
              size: 30,
            ),
          ),
          SizedBox(width: 15),

          // Informations
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.name ?? 'صديق البيئة',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    SizedBox(width: 5),
                    Text('النقاط: ${user?.points ?? 0}'),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.park, color: Colors.green, size: 16),
                    SizedBox(width: 5),
                    Text('الأشجار: ${user?.treesPlanted ?? 0}'),
                  ],
                ),
              ],
            ),
          ),

          // Niveau
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green[700],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'المستوى ${user?.level ?? 1}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Carte de jeu
  Widget _buildGameCard(
      String title,
      String subtitle,
      IconData icon,
      Color color,
      VoidCallback onTap,
      ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.3),
              ],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Menu latéral
  void _showMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.settings, color: Colors.blue),
                title: Text('الإعدادات'),
                onTap: () {
                  Navigator.pop(context);
                  _showComingSoon(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.help, color: Colors.green),
                title: Text('المساعدة'),
                onTap: () {
                  Navigator.pop(context);
                  _showComingSoon(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.info, color: Colors.orange),
                title: Text('حول التطبيق'),
                onTap: () {
                  Navigator.pop(context);
                  _showAboutDialog(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.exit_to_app, color: Colors.red),
                title: Text('تسجيل الخروج'),
                onTap: () {
                  Navigator.pop(context);
                  _showLogoutDialog(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Dialogue des statistiques
  void _showStatistics(BuildContext context, UserModel? user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('📊 إحصائياتي', textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStatItem('🎯 النقاط الكلية', '${user?.points ?? 0}', Icons.star, Colors.amber),
            _buildStatItem('🌳 الأشجار المزروعة', '${user?.treesPlanted ?? 0}', Icons.park, Colors.green),
            _buildStatItem('♻️ النفايات المجموعة', '${user?.trashCollected ?? 0}', Icons.delete, Colors.orange),
            _buildStatItem('📈 المستوى', '${user?.level ?? 1}', Icons.leaderboard, Colors.blue),
          ],
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('حسناً'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label),
      trailing: Text(
        value,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  // Dialogue "قريباً"
  void _showComingSoon(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('قريباً', textAlign: TextAlign.center),
        content: Text(
          'هذه الميزة قيد التطوير\nستكون متاحة قريباً!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('حسناً'),
            ),
          ),
        ],
      ),
    );
  }

  // Dialogue "حول التطبيق"
  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('حول التطبيق', textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.eco, size: 60, color: Colors.green),
            SizedBox(height: 10),
            Text(
              'الطبيعة الخضراء',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'تطبيق تعليمي بيئي للأطفال\nلتعلم حماية البيئة والاستدامة',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('إغلاق'),
            ),
          ),
        ],
      ),
    );
  }

  // Dialogue تسجيل الخروج
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تسجيل الخروج', textAlign: TextAlign.center),
        content: Text('هل أنت متأكد أنك تريد تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Ici vous pouvez ajouter la logique de déconnexion
              _showComingSoon(context);
            },
            child: Text('تأكيد'),
          ),
        ],
      ),
    );
  }
}