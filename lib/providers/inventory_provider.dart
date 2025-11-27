import 'package:flutter/material.dart';
import '../models/inventory_item.dart';
import '../services/supabase_service.dart';

class InventoryProvider with ChangeNotifier {
  final SupabaseService _supabaseService = SupabaseService();
  
  List<InventoryItem> _items = [];
  bool _isLoading = false;
  String? _error;

  List<InventoryItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Get items by category
  List<InventoryItem> getItemsByCategory(String category) {
    if (category == 'All') return _items;
    return _items.where((item) => item.category == category).toList();
  }

  // Get low stock items
  List<InventoryItem> get lowStockItems => 
      _items.where((item) => item.isLowStock).toList();

  // Get total inventory value
  double get totalInventoryValue => 
      _items.fold(0, (sum, item) => sum + item.totalValue);

  // Get total items count
  int get totalItemsCount => _items.length;

  // Get total quantity
  int get totalQuantity => 
      _items.fold(0, (sum, item) => sum + item.quantity);

  // Fetch all inventory items
  Future<void> fetchInventoryItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _items = await _supabaseService.getInventoryItems();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add a new inventory item
  Future<void> addInventoryItem(InventoryItem item) async {
    try {
      final newItem = await _supabaseService.createInventoryItem(item);
      _items.insert(0, newItem);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Update an inventory item
  Future<void> updateInventoryItem(String id, InventoryItem item) async {
    try {
      final updatedItem = await _supabaseService.updateInventoryItem(id, item);
      final index = _items.indexWhere((i) => i.id == id);
      if (index != -1) {
        _items[index] = updatedItem;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Delete an inventory item
  Future<void> deleteInventoryItem(String id) async {
    try {
      await _supabaseService.deleteInventoryItem(id);
      _items.removeWhere((item) => item.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // Update quantity
  Future<void> updateQuantity(String id, int newQuantity) async {
    try {
      final updatedItem = await _supabaseService.updateQuantity(id, newQuantity);
      final index = _items.indexWhere((i) => i.id == id);
      if (index != -1) {
        _items[index] = updatedItem;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }
}
