void main() {
  // Initial Cart Items

  List<double> cartPrices = [5.0, 12.0, 45.0, 8.50, 20.0, 2.0, 40.0, 100.0];

  print("--- Shopping Cart Simulation ---\n");

  print("Original CartPrices: $cartPrices\n");

  // ANONYMOUS FUNCTION(Filter out items below $10)//

  List<double> filteredCart = cartPrices.where((price) {
    return price >= 10; // This creates a new list with items $10 or more
  }).toList();

  print("Filtered Cart (items >= \$10): $filteredCart\n");


  //HIGHER-ORDER FUNCTION(Applies a 10% discount to all items)
  
  double seasonalDiscount(double price) => price * 0.90; 

  // Pass the list AND the function into applyDiscount
  List<double> discountedCart = applyDiscount(filteredCart, seasonalDiscount);
  
  print("Cart after 10% Seasonal Discount: $discountedCart\n");


  //STANDARD FUNCTION (Calculates the total with an 8% tax rate)

  double totalWithTax = calculateTotal(discountedCart, taxRate: 0.08);
  
  print("Total with Tax (8%): \$${totalWithTax.toStringAsFixed(2)}");

  // RECURSIVE FUNCTION (Applies a special discount based on factorial of item count)

  int itemCount = discountedCart.length;
  int factorialPercent = calculateFactorialDiscount(itemCount);
  
  print("\nSpecial Factorial Discount earned based on $itemCount items: $factorialPercent%");

  // Applies the special factorial discount to the final total. The discount is capped at 100% to avoid negative prices.
  if (factorialPercent > 100) {
    factorialPercent = 100;
  } 

  double finalDiscountAmount = totalWithTax * (factorialPercent / 100);
  double finalPrice = totalWithTax - finalDiscountAmount;
  
  if (finalPrice < 0) finalPrice = 0; // Safety check

  print("-----------------------------------");
  print("FINAL PRICE TO PAY: \$${finalPrice.toStringAsFixed(2)}");
}

// FUNCTION DEFINITIONS

// 1. Standard Function with Optional Parameters
double calculateTotal(List<double> prices, {double taxRate = 0.0}) {
  double total = 0.0;
  for (double price in prices) {
    total += price;
  }
  // Apply tax
  return total * (1 + taxRate);
}

// 2. Higher-Order Function
// Takes a list of prices and a Function as parameters
List<double> applyDiscount(List<double> prices, double Function(double) discountFunc) {
  List<double> newPrices = [];
  for (double price in prices) {
    // Execute the passed function on the price
    newPrices.add(discountFunc(price));
  }
  return newPrices;
}

// 3. Recursive Function
// Calculates n! (factorial)
int calculateFactorialDiscount(int n) {
  // Base case: if items are 1 or 0, return 1
  if (n <= 1) {
    return 1;
  }
  // Recursive call
  return n * calculateFactorialDiscount(n - 1);
}