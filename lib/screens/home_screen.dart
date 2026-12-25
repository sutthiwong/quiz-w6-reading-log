import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // สุทธิวงค์ ทิพย์มาก
  final List<Book> _books = [];

  int get _finishedCount => _books.where((b) => b.finished).length;

  Future<void> _openAddScreen() async {
    final Book? newBook = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || newBook == null) return;
    setState(() {
      _books.add(newBook);
    });
  }

  Future<void> _openDetailScreen(Book book) async {
    final bool? isDone = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || isDone != true) return;
    setState(() {
      book.finished = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'อ่านจบ $_finishedCount/${_books.length} เล่ม',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (context, index) {
                      final book = _books[index];
                      return InkWell(
                        onTap: () => _openDetailScreen(book),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(child: Text('${book.pages}')),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  book.title,
                                  style: TextStyle(
                                    decoration: book.finished
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: book.finished
                                        ? Colors.grey
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(
                                book.finished
                                    ? Icons.check_circle
                                    : Icons.menu_book,
                                color: book.finished
                                    ? Colors.teal
                                    : Colors.black87,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}
