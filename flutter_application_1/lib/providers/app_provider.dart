import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

import '../database/hive_database.dart';
import '../models/pickup_request.dart';
import '../models/user_preferences.dart';
import '../models/waste_category.dart';
import '../services/auth_service.dart';
import '../services/firebase_service.dart';

class AppProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final Box<WasteCategory> categoryBox = Hive.box<WasteCategory>(
    HiveDatabase.categoryBoxName,
  );
  final Box<PickupRequest> requestBox = Hive.box<PickupRequest>(
    HiveDatabase.requestBoxName,
  );
  final Box<UserPreferences> preferenceBox = Hive.box<UserPreferences>(
    HiveDatabase.preferenceBoxName,
  );

  bool isLoading = false;
  String? userEmail;
  bool isAdmin = false;
  String currentRegion = 'Greater Accra';
  bool notificationsEnabled = true;
  int activeTab = 0;
  String errorMessage = '';
  String _themeModeString = 'system';

  ThemeMode get themeMode {
    switch (_themeModeString) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  List<WasteCategory> get categories => categoryBox.values.toList();
  List<PickupRequest> get requests => requestBox.values.toList();

  List<PickupRequest> get myRequests {
    return requests.where((request) => request.userEmail == userEmail).toList();
  }

  List<PickupRequest> get filteredRequests {
    return requests.where((request) => request.city == currentRegion).toList();
  }

  String formatDate(DateTime date) => DateFormat('EEE, MMM d').format(date);

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  void setActiveTab(int index) {
    activeTab = index;
    notifyListeners();
  }

  Future<void> loadInitialData() async {
    setLoading(true);
    final preferences = preferenceBox.get('current');
    if (preferences != null) {
      currentRegion = preferences.city == 'Accra'
          ? 'Greater Accra'
          : preferences.city;
      notificationsEnabled = preferences.notificationsEnabled;
      _themeModeString = preferences.themeMode;
    }

    userEmail = _authService.currentUserEmail();
    isAdmin = userEmail?.toLowerCase() == 'admin@ecowastemanager.com';
    setLoading(false);
  }

  Future<void> login(String email, String password) async {
    try {
      setLoading(true);
      userEmail = await _authService.login(email.trim(), password.trim());
      isAdmin = userEmail?.toLowerCase() == 'admin@ecowastemanager.com';
    } catch (error) {
      errorMessage = error.toString();
      rethrow;
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  Future<void> register(String email, String password) async {
    try {
      setLoading(true);
      userEmail = await _authService.register(email.trim(), password.trim());
      isAdmin = userEmail?.toLowerCase() == 'admin@ecowastemanager.com';
    } catch (error) {
      errorMessage = error.toString();
      rethrow;
    } finally {
      setLoading(false);
      notifyListeners();
    }
  }

  Future<void> logout() async {
    setLoading(true);
    await _authService.signOut();
    userEmail = null;
    isAdmin = false;
    setLoading(false);
    notifyListeners();
  }

  Future<void> savePreferences(String region, bool notifications) async {
    final preferences = UserPreferences(
      city: region,
      notificationsEnabled: notifications,
      themeMode: _themeModeString,
    );
    await preferenceBox.put('current', preferences);
    currentRegion = region;
    notificationsEnabled = notifications;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    switch (_themeModeString) {
      case 'light':
        _themeModeString = 'dark';
        break;
      case 'dark':
        _themeModeString = 'system';
        break;
      default:
        _themeModeString = 'light';
        break;
    }
    final preferences = preferenceBox.get('current');
    if (preferences != null) {
      await preferenceBox.put(
        'current',
        preferences.copyWith(themeMode: _themeModeString),
      );
    } else {
      await preferenceBox.put(
        'current',
        UserPreferences(
          city: currentRegion,
          notificationsEnabled: notificationsEnabled,
          themeMode: _themeModeString,
        ),
      );
    }
    notifyListeners();
  }

  Future<void> schedulePickup({
    required WasteCategory category,
    required String address,
    required String city,
    required DateTime scheduledAt,
    required String notes,
  }) async {
    final request = PickupRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      categoryId: category.id,
      categoryName: category.name,
      address: address.trim(),
      city: city,
      scheduledAt: scheduledAt,
      notes: notes.trim(),
      status: 'Pending',
      createdAt: DateTime.now(),
      userEmail: userEmail ?? 'guest@ecowaste.com',
    );

    setLoading(true);
    await requestBox.put(request.id, request);
    await _saveRequestToFirestore(request);
    setLoading(false);
    notifyListeners();
  }

  Future<void> updateRequestStatus(String id, String status) async {
    final request = requestBox.get(id);
    if (request == null) return;
    await requestBox.put(id, request.copyWith(status: status));
    await _saveRequestToFirestore(request.copyWith(status: status));
    notifyListeners();
  }

  Future<void> deleteRequest(String id) async {
    await requestBox.delete(id);
    if (FirebaseService.available) {
      try {
        await FirebaseFirestore.instance
            .collection('pickup_requests')
            .doc(id)
            .delete();
      } catch (_) {}
    }
    notifyListeners();
  }

  Future<void> _saveRequestToFirestore(PickupRequest request) async {
    if (!FirebaseService.available) {
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('pickup_requests')
          .doc(request.id)
          .set({
            'id': request.id,
            'categoryId': request.categoryId,
            'categoryName': request.categoryName,
            'address': request.address,
            'city': request.city,
            'scheduledAt': request.scheduledAt.toIso8601String(),
            'notes': request.notes,
            'status': request.status,
            'createdAt': request.createdAt.toIso8601String(),
            'userEmail': request.userEmail,
          });
    } catch (_) {
      // Firestore sync is optional; local Hive storage remains primary.
    }
  }

  List<Map<String, dynamic>> get pickupStatistics {
    final total = requests.length;
    final pending = requests
        .where((request) => request.status == 'Pending')
        .length;
    final approved = requests
        .where((request) => request.status == 'Approved')
        .length;
    final completed = requests
        .where((request) => request.status == 'Completed')
        .length;

    return [
      {'title': 'Total requests', 'value': total},
      {'title': 'Pending', 'value': pending},
      {'title': 'Approved', 'value': approved},
      {'title': 'Completed', 'value': completed},
    ];
  }
}
