import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/inventory_item.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Fetch all inventory items
  Future<List<InventoryItem>> getInventoryItems() async {
    try {
      final response = await _client
          .from('inventory_items')
          .select()
          .order('created_at', ascending: false);
      
      return (response as List).map((json) => InventoryItem.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch inventory items: $e');
    }
  }

  // Create a new inventory item
  Future<InventoryItem> createInventoryItem(InventoryItem item) async {
    try {
      final response = await _client
          .from('inventory_items')
          .insert(item.toJson())
          .select()
          .single();
      
      return InventoryItem.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create inventory item: $e');
    }
  }

  // Update an inventory item
  Future<InventoryItem> updateInventoryItem(String id, InventoryItem item) async {
    try {
      final response = await _client
          .from('inventory_items')
          .update(item.toJson())
          .eq('id', id)
          .select()
          .single();
      
      return InventoryItem.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update inventory item: $e');
    }
  }

  // Delete an inventory item
  Future<void> deleteInventoryItem(String id) async {
    try {
      await _client
          .from('inventory_items')
          .delete()
          .eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete inventory item: $e');
    }
  }

  // Update item quantity
  Future<InventoryItem> updateQuantity(String id, int newQuantity) async {
    try {
      final response = await _client
          .from('inventory_items')
          .update({
            'quantity': newQuantity,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', id)
          .select()
          .single();
      
      return InventoryItem.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update quantity: $e');
    }
  }
}
