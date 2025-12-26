class GenericRepository<T> {
  final List<T> _item=[];
  
  // To add items for the list above
  void add(T item){
    _item.add(item);
  }

  // To get all _item list unmodifiabel
  List<T> getAll() {
    return List.unmodifiable(_item);
  }
  // To sort _items:
  List<T> sort(int Function(T a, T b) sorted){
    final sortedList = List<T>.from(_item);
    sortedList.sort(sorted);
    return sortedList;
  }

  // To filter _items:
  List<T> filter(bool Function(T item) filtered) {
    return _item.where(filtered).toList();
  }

  // To know the length
  int get length => _item.length;

  // Checking if empty or not
  bool get isEmpty => _item.isEmpty;

  // Clear items from _item
  void clear(){
    _item.clear();
  }
}