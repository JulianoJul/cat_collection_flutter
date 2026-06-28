import 'dart:io';
import 'package:flutter/material.dart';
import '../models/cat.dart';
import '../services/database_service.dart';
import 'add_cat_screen.dart';
import 'cat_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Cat> _cats = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadCats();
  }

  Future<void> _loadCats() async {
    final cats = await DatabaseService.getAllCats();
    setState(() {
      _cats = cats;
      _loading = false;
    });
  }

  Future<void> _addCat() async {
    final cat = await Navigator.push<Cat>(
      context,
      MaterialPageRoute(builder: (_) => const AddCatScreen()),
    );
    if (cat != null) {
      final saved = await DatabaseService.insertCat(cat);
      setState(() => _cats.insert(0, saved));
    }
  }

  void _openDetail(Cat cat) async {
    final deletedId = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => CatDetailScreen(cat: cat)),
    );
    if (deletedId != null) {
      await DatabaseService.deleteCat(deletedId);
      setState(() => _cats.removeWhere((c) => c.id == deletedId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cat Collection'),
        centerTitle: true,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _cats.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.pets, size: 80, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('No cats yet', style: TextStyle(fontSize: 20, color: Colors.grey)),
                      SizedBox(height: 8),
                      Text('Tap + to add your first cat', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: _cats.length,
                  itemBuilder: (ctx, i) {
                    final cat = _cats[i];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage: cat.photoPath != null ? FileImage(File(cat.photoPath!)) : null,
                          child: cat.photoPath == null ? const Icon(Icons.pets) : null,
                        ),
                        title: Text(cat.name),
                        subtitle: Text(cat.rarity.label),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _openDetail(cat),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addCat,
        tooltip: 'Add cat',
        child: const Icon(Icons.add),
      ),
    );
  }
}
