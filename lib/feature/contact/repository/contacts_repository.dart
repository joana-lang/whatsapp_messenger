import 'dart:developer' as dev;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_messenger/common/models/user_model.dart';

final contactsRepositoryProvider = Provider((ref) {
  return ContactsRepository(firestore: FirebaseFirestore.instance);
});

class ContactsRepository {
  final FirebaseFirestore firestore;

  ContactsRepository({required this.firestore});

  String _normalizeToLast10Digits(String rawPhone) {
    final digitsOnly = rawPhone.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length >= 10) {
      return digitsOnly.substring(digitsOnly.length - 10);
    }
    return digitsOnly;
  }

  Future<List<List<UserModel>>> getAllContacts() async {
    List<UserModel> firebaseContacts = [];
    List<UserModel> phoneContacts = [];

    try {
      if (await FlutterContacts.requestPermission()) {
        final userCollection = await firestore.collection('users').get();
        final allContactsInThePhone = await FlutterContacts.getContacts(
          withProperties: true,
        );

        debugPrint('=== DEBUG CONTACTOS ===');
        for (var doc in userCollection.docs) {
          final rawDocPhone = (doc.data()['phoneNumber'] ?? '').toString();
          debugPrint(
            'Firestore doc ${doc.id}: "$rawDocPhone" -> norm: "${_normalizeToLast10Digits(rawDocPhone)}"',
          );
        }
        for (var c in allContactsInThePhone) {
          final phones = c.phones.map((p) => p.number).toList();
          final norms = phones.map(_normalizeToLast10Digits).toList();
          debugPrint('Phone "${c.displayName}": $phones -> norm: $norms');
        }

        for (var contact in allContactsInThePhone) {
          if (contact.phones.isEmpty) continue;

          final rawPhoneNumber = contact.phones.first.number.trim();
          final contactLast10 = _normalizeToLast10Digits(rawPhoneNumber);
          bool isContactFound = false;

          for (var firebaseContactData in userCollection.docs) {
            var firebaseContact = UserModel.fromMap(firebaseContactData.data());
            final firebaseLast10 =
                _normalizeToLast10Digits(firebaseContact.phoneNumber);

            if (contactLast10.isNotEmpty && contactLast10 == firebaseLast10) {
              firebaseContacts.add(firebaseContact);
              isContactFound = true;
              break;
            }
          }

          if (!isContactFound) {
            phoneContacts.add(
              UserModel(
                username: contact.displayName,
                uid: '',
                profileImageUrl: '',
                active: false,
                lastSeen: 0,
                phoneNumber: rawPhoneNumber,
                groupId: [],
              ),
            );
          }
        }
      }
    } catch (e, stackTrace) {
      debugPrint(e.toString());
      dev.log(e.toString(), stackTrace: stackTrace);
    }

    return [firebaseContacts, phoneContacts];
  }
}
