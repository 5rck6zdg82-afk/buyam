class ProductEditorValidator {
  static String? validateName(String value) => value.trim().isEmpty ? 'Product name is required' : null;

  static String? validatePrice(double value) => value <= 0 ? 'Price must be greater than zero' : null;

  static String? validateStock(int value) => value < 0 ? 'Stock cannot be negative' : null;
}
