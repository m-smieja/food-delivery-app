import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Android emulator: 10.0.2.2
  // iOS simulator: localhost
  // Fizyczne urządzenie: adres IP komputera
  static const String baseUrl = 'http://10.0.2.2:3000/api';
  
  // Timeout
  static const Duration timeout = Duration(seconds: 10);

  // GET Restauracje
  static Future<List<dynamic>> getRestaurants({String? cuisine}) async {
    try {
      final url = cuisine != null 
        ? '$baseUrl/restaurants?cuisine=$cuisine'
        : '$baseUrl/restaurants';
      
      final response = await http.get(Uri.parse(url)).timeout(timeout);
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      throw Exception('Błąd pobierania restauracji: ${response.statusCode}');
    } catch (e) {
      throw Exception('Błąd połączenia: $e');
    }
  }

  // GET Kategorie kuchni
  static Future<List<dynamic>> getCuisineCategories() async {
    try {
      final response = await http
        .get(Uri.parse('$baseUrl/restaurants/cuisines'))
        .timeout(timeout);
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      throw Exception('Błąd pobierania kategorii');
    } catch (e) {
      throw Exception('Błąd połączenia: $e');
    }
  }

  // GET Menu restauracji
  static Future<Map<String, dynamic>> getRestaurantMenu(int restaurantId) async {
    try {
      final response = await http
        .get(Uri.parse('$baseUrl/menu/restaurant/$restaurantId'))
        .timeout(timeout);
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      throw Exception('Błąd pobierania menu');
    } catch (e) {
      throw Exception('Błąd połączenia: $e');
    }
  }

  // POST Złóż zamówienie
  static Future<Map<String, dynamic>> createOrder({
    required int customerId,
    required int addressId,
    required int restaurantId,
    required String paymentMethod,
    String? specialNotes,
    required List<Map<String, int>> items,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/orders'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'customer_id': customerId,
          'address_id': addressId,
          'restaurant_id': restaurantId,
          'payment_method': paymentMethod,
          'special_notes': specialNotes,
          'items': items,
        }),
      ).timeout(timeout);
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        return json.decode(response.body);
      }
      
      // Obsługa błędów walidacji
      final error = json.decode(response.body);
      throw Exception(error['message'] ?? 'Błąd składania zamówienia');
    } catch (e) {
      throw Exception('Błąd: $e');
    }
  }

  // GET Historia zamówień
  static Future<List<dynamic>> getOrderHistory(int customerId) async {
    try {
      final response = await http
        .get(Uri.parse('$baseUrl/orders/history/$customerId'))
        .timeout(timeout);
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      throw Exception('Błąd pobierania historii');
    } catch (e) {
      throw Exception('Błąd połączenia: $e');
    }
  }

  // GET Szczegóły zamówienia
  static Future<Map<String, dynamic>> getOrderDetails(int orderId) async {
    try {
      final response = await http
        .get(Uri.parse('$baseUrl/orders/$orderId'))
        .timeout(timeout);
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      throw Exception('Błąd pobierania zamówienia');
    } catch (e) {
      throw Exception('Błąd połączenia: $e');
    }
  }
}