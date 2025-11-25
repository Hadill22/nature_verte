import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:convert';

class EcoChatbotScreen extends StatefulWidget {
  const EcoChatbotScreen({Key? key}) : super(key: key);

  @override
  State<EcoChatbotScreen> createState() => _EcoChatbotScreenState();
}

class _EcoChatbotScreenState extends State<EcoChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _serverController = TextEditingController();
  final List<Map<String, String>> _messages = [];
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = false;
  StreamSubscription<String>? _subscription;

  String _serverUrl = "http://10.0.2.2:8000"; // valeur par défaut

  @override
  void initState() {
    super.initState();
    _loadServerUrl(); // charger IP sauvegardée au démarrage
  }

  /// Charger l'IP depuis SharedPreferences
  Future<void> _loadServerUrl() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _serverUrl = prefs.getString("server_url") ?? _serverUrl;
      _serverController.text = _serverUrl;
    });
  }

  /// Sauvegarder l'IP dans SharedPreferences
  Future<void> _saveServerUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("server_url", url);
  }

  Future<void> sendMessage() async {
    if (_controller.text.isEmpty) return;

    String userMessage = _controller.text;
    _controller.clear();

    setState(() {
      _messages.add({"role": "user", "content": userMessage});
      _messages.add({"role": "assistant", "content": ""});
      _isLoading = true;
    });

    try {
      final request = http.Request(
        "POST",
        Uri.parse("$_serverUrl/generate"),
      );

      request.headers["Content-Type"] = "application/json";
      request.body = jsonEncode({
        "prompt": userMessage,
        "max_tokens": 2048,
        "stream": true,
      });

      final response = await request.send();

      if (response.statusCode == 200) {
        _subscription = response.stream.transform(utf8.decoder).listen(
              (chunk) {
            setState(() {
              _messages[_messages.length - 1]["content"] =
                  (_messages.last["content"] ?? "") + chunk;
            });
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
            );
          },
          onDone: () {
            setState(() {
              _isLoading = false;
            });
          },
        );
      } else {
        setState(() {
          _messages.add({
            "role": "assistant",
            "content": "⚠️ خطأ في الاتصال بالخادم ($_serverUrl)."
          });
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _messages.add({"role": "assistant", "content": "⚠️ فشل الاتصال: $e"});
        _isLoading = false;
      });
    }
  }

  void stopResponse() {
    _subscription?.cancel();
    setState(() {
      _isLoading = false;
    });
  }

  void clearMessages() {
    _subscription?.cancel();
    setState(() {
      _messages.clear();
      _isLoading = false;
    });
  }

  void changeServerDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("🔧 تحوير عنوان الخادم", textAlign: TextAlign.right),
        content: TextField(
          controller: _serverController,
          decoration: const InputDecoration(
            labelText: "عنوان الخادم (http://IP:PORT)",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء", textAlign: TextAlign.right),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _serverUrl = _serverController.text.trim();
              });
              _saveServerUrl(_serverUrl);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("✅ تمّ تسجيل عنوان الخادم بنجاح", textAlign: TextAlign.right)),
              );
            },
            child: const Text("تسجيل", textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _controller.dispose();
    _serverController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🤖 المساعد البيئي", textAlign: TextAlign.right),
        backgroundColor: Colors.green.shade700,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            tooltip: "Changer serveur",
            icon: const Icon(Icons.settings_ethernet),
            onPressed: changeServerDialog,
          ),
          IconButton(
            tooltip: "Vider la discussion",
            icon: const Icon(Icons.delete_forever),
            onPressed: clearMessages,
          ),
          IconButton(
            tooltip: "Arrêter la réponse",
            icon: const Icon(Icons.stop_circle),
            onPressed: stopResponse,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                bool isUser = msg["role"] == "user";
                return Align(
                  alignment:
                  isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 14),
                    decoration: BoxDecoration(
                      color:
                      isUser ? Colors.green[300] : Colors.blueGrey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg["content"]!,
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[200],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      hintText: "اكتب سؤالك هنا...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}