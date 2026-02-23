// lib/pages/contact_list_page.dart
import 'package:flutter/material.dart';
import '../models/contact.dart';

class ContactListPage extends StatelessWidget {
  const ContactListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data - nanti bisa dari API
    final contacts = List.generate(
      50,
      (index) => Contact(
        name: 'Contact ${index + 1}',
        phone:
            '+62 812 ${index.toString().padLeft(4, '0')} ${index.toString().padLeft(4, '0')}',
        imageUrl: 'https://picsum.photos/seed/${index + 1}/150',
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Kontak Saya')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(contact.imageUrl),
            ),
            title: Text(contact.name),
            subtitle: Text(contact.phone),
            onTap: () {
              print('Tapped: ${contact.name}');
            },
          );
        },
      ),
    );
  }
}
