
// import 'package:contacts_service/contacts_service.dart';
import 'package:flutter/material.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';

import '../../helpers/navigation_helpers.dart';

class SelectContactScreen extends StatefulWidget {
  const SelectContactScreen({super.key});

  @override
  State<SelectContactScreen> createState() => _SelectContactScreenState();
}

class _SelectContactScreenState extends State<SelectContactScreen> {
  bool isLoading = true;

  // late final List<Contact> contacts;

  // List<Contact> fcontacts = [];

  String searchString = '';

  TextEditingController searchController = TextEditingController();

  Future<void> _init() async {
    // contacts = await ContactsService.getContacts(withThumbnails: false);
    filter('');

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();

    _init();
  }

  void filter(String searchStr) {
    // final filtered = contacts.where((c) {
    //   if (c.givenName != null) {
    //     return c.givenName!.toLowerCase().contains(searchStr.toLowerCase());
    //   }

    //   if (c.familyName != null) {
    //     return c.familyName!.toLowerCase().contains(searchStr.toLowerCase());
    //   }

    //   if (c.phones != null) {
    //     for (final p in c.phones!) {
    //       if (p.value != null) {
    //         return p.value!.toLowerCase().contains(searchStr.toLowerCase());
    //       }
    //     }
    //   }

    //   return false;
    // });

    // setState(() {
    //   fcontacts = filtered.toList();
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Contact'),
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: const TextStyle(
          color: green,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: !isLoading
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
              child: Column(
                children: [
                  TextFormField(
                    controller: searchController,
                    onChanged: filter,
                    decoration: const InputDecoration(hintText: 'Search'),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: 1, // fcontacts.length,
                      itemBuilder: (context, index) {
                        // final c = [0];
                        return null; // fcontacts[index];

                        // if (c.givenName != null && c.givenName!.isNotEmpty) {
                        //   return _ContactTile(contact: c);
                        // } else {
                        //   return const SizedBox();
                        // }
                      },
                    ),
                  ),
                ],
              ),
            )
          : const CentralProgressIndicator(),
    );
  }
}

// class _ContactTile extends StatelessWidget {
//   const _ContactTile({
//     required this.contact,
//   });

//   final Contact contact;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () async {
//         FocusScope.of(context).unfocus();
//         SelectedContact? scontact;
//         if (contact.phones != null && contact.phones!.isNotEmpty) {
//           if (contact.phones!.length > 1) {
//             /// more than on numbers
//             final Set phones = <Item>{};

//             for (final p in contact.phones!) {
//               if (p.value != null && p.value!.isNotEmpty) {
//                 p.value!.replaceAll(' ', '');
//                 phones.add(p);
//               }
//             }

//             scontact = await showDialog(
//               context: context,
//               builder: (context) => SimpleDialog(
//                 title: const Text(
//                   'Select a number',
//                   style: TextStyle(color: red),
//                 ),
//                 children: phones
//                     .map(
//                       (e) => ListTile(
//                         title: Text(e.value!),
//                         onTap: () {
//                           if (e.value!.length >= 10) {
//                             String filteredMobile =
//                                 e.value!.replaceAll(' ', '');
//                             filteredMobile = filteredMobile
//                                 .substring(filteredMobile.length - 10);
//                             final sc = SelectedContact(
//                               firstName: contact.givenName ?? '',
//                               lastname: contact.familyName ?? '',
//                               mobile: filteredMobile,
//                               image: contact.avatar != null &&
//                                       contact.avatar!.isNotEmpty
//                                   ? contact.avatar
//                                   : null,
//                               company: contact.company ?? '',
//                               email: contact.emails!.isNotEmpty
//                                   ? contact.emails!.first.value!
//                                   : '',
//                               designation: contact.jobTitle ?? '',
//                             );

//                             Navigator.pop(context, sc);
//                           } else {
//                             pop(context);
//                             snak(context, 'Invalid mobile number');
//                           }
//                         },
//                       ),
//                     )
//                     .toList(),
//               ),
//             );

//             if (scontact != null) {
//               if (!context.mounted) return;
//               Navigator.pop(context, scontact);
//             }
//           } else {
//             final val = contact.phones!.first.value!;
//             if (val.length >= 10) {
//               String filteredMobile = val.replaceAll(' ', '');

//               filteredMobile =
//                   filteredMobile.substring(filteredMobile.length - 10);
//               final sc = SelectedContact(
//                 firstName: contact.givenName ?? '',
//                 lastname: contact.familyName ?? '',
//                 mobile: filteredMobile,
//                 image: contact.avatar != null && contact.avatar!.isNotEmpty
//                     ? contact.avatar
//                     : null,
//                 company: contact.company ?? '',
//                 email: contact.emails!.isNotEmpty
//                     ? contact.emails!.first.value!
//                     : '',
//                 designation: contact.jobTitle ?? '',
//               );

//               Navigator.pop(context, sc);
//             } else {
//               pop(context);
//               snak(context, 'Invalid mobile number');
//             }
//           }
//           //
//         } else {
//           /// no numbers
//           showDialog(
//             context: context,
//             builder: (context) => const AlertDialog(
//               title: Text(
//                 'Couldn\'t select this contact',
//                 style: TextStyle(color: red),
//               ),
//               content: Text('This contact has no phone number'),
//             ),
//           );
//         }
//       },
//       onTapDown: (_) {
//         FocusScope.of(context).unfocus();
//       },
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
//         child: Row(
//           children: [
//             CircleAvatar(
//                 radius: 20,
//                 backgroundImage: contact.avatar != null &&
//                         contact.avatar!.isNotEmpty
//                     ? MemoryImage(contact.avatar!)
//                     : Image.asset('assets/images/default_profile.png').image),
//             const SizedBox(width: defaultPadding / 2),
//             Text(
//               '${contact.givenName ?? ''} ${contact.familyName ?? ''}',
//               style: const TextStyle(fontWeight: FontWeight.bold),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class SelectedContact extends Equatable {
//   final String firstName;
//   final String lastname;

//   final String mobile;

//   final Uint8List? image;

//   final String company;

//   final String email;

//   final String designation;

//   const SelectedContact({
//     required this.firstName,
//     required this.lastname,
//     required this.mobile,
//     required this.image,
//     required this.company,
//     required this.email,
//     required this.designation,
//   });

//   factory SelectedContact.fromPhoneContact(Contact contact, String mobile) {
//     return SelectedContact(
//       firstName: contact.givenName ?? '',
//       lastname: contact.familyName ?? '',
//       mobile: mobile,
//       image: contact.avatar != null && contact.avatar!.isNotEmpty
//           ? contact.avatar
//           : null,
//       company: contact.company ?? '',
//       email: contact.emails!.first.value ?? '',
//       designation: contact.jobTitle ?? '',
//     );
//   }

//   @override
//   List<Object?> get props => [
//         firstName,
//         lastname,
//         mobile,
//         image,
//         company,
//         email,
//         designation,
//       ];

//   @override
//   bool? get stringify => true;
// }
