import 'package:my_cli/linked_list.dart';

void main() {
  LinkedList<int> list = LinkedList<int>();
  list.addFront(100);
  list.addFront(20);
  list.addFront(50);
  list.printList();
  print('----------------------------------------');
  print(list.nGetItem(2));
  print('----------------------------------------');
  print(list.searchIndex(40));
}



/*

class Solution {
  String reverseVowels(String s) {
    final vowels = 'aeiouAEIOU';
    final chars = s.split('');
    int left = 0;
    int right = chars.length - 1;

    while (left < right) {
      while (left < right && !vowels.contains(chars[left])) {
        // Check if the character at left pointer is not a vowel
        left++; // Move the left pointer inward
      }
      while (left < right && !vowels.contains(chars[right])) {
        // Check if the character at right pointer is not a vowel
        right--;
      }
      if (left < right) {
        final temp = chars[left]; // Swap the vowels
        chars[left] = chars[right]; // Swap the vowels
        chars[right] = temp; // Swap the vowels
        left++; // Move the left pointer inward
        right--; // Move the right pointer inward
      }
    }

    return chars.join('');
  }
}
*/