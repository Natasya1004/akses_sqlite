import 'package:akses_sqlite/helpers/dbhelper.dart';
import 'package:akses_sqlite/models/contact.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'entryform.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _count = 0;
  List<Contact> _contactList = [];

  @override
  void initState() {
    super.initState();
    updateListView();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coba Akses SQLite'),
        backgroundColor: Colors.blue, // Memaksa warna AppBar menjadi biru solid
      ),
      body: createListView(),
      floatingActionButton: FloatingActionButton(
        backgroundColor:
            Colors.blue, // Memaksa tombol + menjadi warna biru bulat
        child: const Icon(Icons.add, color: Colors.white),
        tooltip: 'Tambah Contact',
        onPressed: () async {
          var contact = await navigateToEntryForm(context, Contact("", ""));
          if (contact != null) {
            addContact(contact);
          }
        },
      ),
    );
  }

  Future<Contact?> navigateToEntryForm(
    BuildContext context,
    Contact contact,
  ) async {
    var result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) {
          return EntryForm(contact);
        },
      ),
    );
    return result;
  }

  ListView createListView() {
    return ListView.builder(
      itemCount: _count,
      itemBuilder: (BuildContext context, int index) {
        return Card(
          elevation: 2.0,
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.red,
              child: Icon(Icons.people, color: Colors.white),
            ),
            title: Text(_contactList[index].name),
            subtitle: Text(_contactList[index].phone.toString()),
            trailing: GestureDetector(
              child: const Icon(Icons.delete, color: Colors.grey),
              onTap: () {
                if (_contactList[index].id != null) {
                  deleteContact(_contactList[index].id!);
                }
              },
            ),
            onTap: () async {
              var contact = await navigateToEntryForm(
                context,
                _contactList[index],
              );
              if (contact != null) {
                editContact(contact);
              }
            },
          ),
        );
      },
    );
  }

  void addContact(Contact contact) async {
    int result = await DbHelper.insert(contact);
    if (result > 0) {
      updateListView();
    }
  }

  void editContact(Contact contact) async {
    int result = await DbHelper.update(contact);
    if (result > 0) {
      updateListView();
    }
  }

  void deleteContact(int id) async {
    int result = await DbHelper.delete(id);
    if (result > 0) {
      updateListView();
    }
  }

  void updateListView() {
    final Future<Database> dbFuture = DbHelper.db();
    dbFuture.then((database) {
      Future<List<Contact>> contactListFuture = DbHelper.getContactList();
      contactListFuture.then((contactList) {
        setState(() {
          _contactList = contactList;
          _count = contactList.length;
        });
      });
    });
  }
}
