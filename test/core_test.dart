import 'package:flutter_test/flutter_test.dart';
import 'package:bizflow/core/network/api_exception.dart';
import 'package:bizflow/core/network/api_response.dart';
import 'package:bizflow/core/utils/validators.dart';
import 'package:bizflow/data/models/product_model.dart';

void main() {
  group('Validators', () {
    test('email returns null for valid email', () {
      expect(Validators.email('user@example.com'), isNull);
    });

    test('email returns error for invalid email', () {
      expect(Validators.email('invalid'), isNotNull);
    });

    test('password returns error for short password', () {
      expect(Validators.password('123'), isNotNull);
    });

    test('required returns error for empty string', () {
      expect(Validators.required(''), isNotNull);
    });
  });

  group('ApiResponse', () {
    test('success response has correct properties', () {
      final response = ApiResponse.success({'key': 'value'});
      expect(response.success, isTrue);
      expect(response.data, {'key': 'value'});
      expect(response.statusCode, 200);
    });

    test('failure response has correct properties', () {
      final response = ApiResponse.failure(statusCode: 404, message: 'Not found');
      expect(response.success, isFalse);
      expect(response.message, 'Not found');
    });
  });

  group('ApiException', () {
    test('identifies unauthorized correctly', () {
      const exception = ApiException(statusCode: 401, message: 'Unauthorized');
      expect(exception.isUnauthorized, isTrue);
      expect(exception.isNotFound, isFalse);
    });

    test('identifies server error correctly', () {
      const exception = ApiException(statusCode: 500, message: 'Server error');
      expect(exception.isServerError, isTrue);
    });
  });

  group('ProductModel', () {
    test('fromMap and toMap roundtrip', () {
      final product = ProductModel(
        id: '1',
        businessId: 'biz1',
        name: 'Test Product',
        sku: 'SKU001',
        category: 'Electronics',
        price: 99.99,
        cost: 50.0,
        stock: 10,
        lowStockAlert: 5,
        createdAt: DateTime(2024, 1, 1),
        updatedAt: DateTime(2024, 1, 1),
      );

      final map = product.toMap();
      final restored = ProductModel.fromMap(map);

      expect(restored.id, product.id);
      expect(restored.name, product.name);
      expect(restored.price, product.price);
      expect(restored.stock, product.stock);
    });

    test('isLowStock returns true when stock below threshold', () {
      final product = ProductModel(
        id: '1',
        businessId: 'biz1',
        name: 'Low Stock Item',
        sku: 'SKU002',
        category: 'General',
        price: 10.0,
        cost: 5.0,
        stock: 3,
        lowStockAlert: 5,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      expect(product.isLowStock, isTrue);
    });
  });
}
