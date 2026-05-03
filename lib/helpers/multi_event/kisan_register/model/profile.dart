class KisanProfile {
  KisanProfile({
    required this.firstName,
    required this.lastName,
    required this.countryCode,
    required this.phone,
    this.email,
    required this.city,
    required this.state,
    required this.source,
    required this.lang,
    required this.clientId,
    required this.clientSecrete,
    required this.token,
    required this.razorpayKey,
    required this.userId,
    this.image,
    required this.orgName,
    this.designation,
    this.whatsAppOpted,
    this.emailSource,
    this.language,
  });

  String get mobile {
    final trimmedMobileNo =
        phone.replaceAll("\\s+", "").replaceFirst("+91", "");

    return trimmedMobileNo;
  }

  final String firstName;

  final String lastName;

  final String phone;

  final String countryCode;

  final String city;

  final String? email;

  final String state;

  final String source;

  final String lang;

  final String clientId;

  final String clientSecrete;

  final String token;

  final String razorpayKey;

  final int userId;

  final String? image;

  final String? orgName;

  final String? designation;

  final bool? whatsAppOpted;

  final String? emailSource;

  final String? language;
}
