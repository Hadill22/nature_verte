import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserModel? _currentUser;

  // GETTER pour currentUser
  UserModel? get currentUser => _currentUser;

  // SETTER pour setUser
  void setUser(UserModel user) {
    _currentUser = user;
    notifyListeners(); // Notifie les écouteurs du changement
  }

  // Méthode pour mettre à jour les points
  void updateUserPoints(int points) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(points: _currentUser!.points + points);
      notifyListeners();
    }
  }

  // Méthode pour planter un arbre
  void plantTree() {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        treesPlanted: _currentUser!.treesPlanted + 1,
        points: _currentUser!.points + 20,
      );
      notifyListeners();
    }
  }

  // Méthode pour collecter des déchets
  void collectTrash() {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        trashCollected: _currentUser!.trashCollected + 1,
        points: _currentUser!.points + 10,
      );
      notifyListeners();
    }
  }
}