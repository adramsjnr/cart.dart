# cart.dart
This Dart program simulates an online shopping cart system and implements the following functionalities:

Standard Functions:
a) calculateTotal: This function accepts a list of item prices and returns the total price.

b) Tax Calculation: Optional parameters are implemented for tax calculation.

Anonymous Functions:

An anonymous function is utilized to filter out items with a price below a specified threshold (items priced under $10).

Higher-Order Functions
a) applyDiscount: This function takes a list of prices and a discount function as parameters. The discount function reduces the price by a percentage (8%).

Recursive Functions:

b) calculateFactorialDiscount: This recursive function calculates a special discount based on the factorial of the number of items in the cart. For instance, if there are 4 items, the discount is calculated as 4! percent.

The program subsequently employs the `applyDiscount` function to apply a discount to all items in the cart and computes the final price after applying the discount and tax, utilizing the `calculateTotal` function. It then utilizes the recursive function for an additional special discount and applies it to the final price.
