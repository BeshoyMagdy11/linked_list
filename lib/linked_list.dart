class LinkedList<E> {
  Node<E>? head;
  Node<E>? tail;
  bool get isEmpty => head == null;

  E nGetItem(int n) {
    int i = 1;
    for (Node<E>? cur = head; cur != null; cur = cur.next, i++) {
      if (i == n) {
        return cur.value;
      }
    }
    throw Exception('Index $n out of bounds');
  }

  int searchIndex(int value) {
    int i = 0;
    for (Node<E>? cur = head; cur != null; cur = cur.next, i++) {
      if (cur.value == value) {
        return i;
      }
    }
    throw Exception('Index $i out of bounds');
  }

  void addFront(E value) {
    head = Node(value: value, next: head);
    tail ??= head;
  }

  void addLast(E value) {
    Node<E> item = Node(value: value);
    if (isEmpty) {
      head = tail = item;
    } else {
      tail!.next = item;
      tail = item;
    }
  }

  void printList() {
    for (Node<E>? cur = head; cur != null; cur = cur.next) {
      print(cur.value);
    }
  }

  @override
  String toString() {
    if (head == null) return 'Empty List';
    return head.toString();
  }
}

class Node<T> {
  T value;
  Node<T>? next;
  Node({required this.value, this.next});

  @override
  String toString() {
    if (next == null) return '$value';
    return '$value -> ${next.toString()}';
  }
}
