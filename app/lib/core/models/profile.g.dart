// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Profile _$ProfileFromJson(Map<String, dynamic> json) => _Profile(
  name: json['name'] as String? ?? '',
  title: json['title'] as String? ?? '',
  company: json['company'] as String? ?? '',
  photoUrl: json['photoUrl'] as String?,
  workType: json['workType'] as String? ?? '',
  interests:
      (json['interests'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  visible: json['visible'] as bool? ?? true,
  showTitle: json['showTitle'] as bool? ?? true,
  showCompany: json['showCompany'] as bool? ?? true,
  showPhoto: json['showPhoto'] as bool? ?? true,
  remindersOn: json['remindersOn'] as bool? ?? true,
  leadsAllowed: json['leadsAllowed'] as bool? ?? true,
  onboarded: json['onboarded'] as bool? ?? false,
  kitLanguage: json['kitLanguage'] as String? ?? 'en',
  leadSharingConsent: json['leadSharingConsent'] as bool?,
  consentAnsweredAt: json['consentAnsweredAt'] == null
      ? null
      : DateTime.parse(json['consentAnsweredAt'] as String),
  consentVersion: json['consentVersion'] as String?,
);

Map<String, dynamic> _$ProfileToJson(_Profile instance) => <String, dynamic>{
  'name': instance.name,
  'title': instance.title,
  'company': instance.company,
  'photoUrl': instance.photoUrl,
  'workType': instance.workType,
  'interests': instance.interests,
  'visible': instance.visible,
  'showTitle': instance.showTitle,
  'showCompany': instance.showCompany,
  'showPhoto': instance.showPhoto,
  'remindersOn': instance.remindersOn,
  'leadsAllowed': instance.leadsAllowed,
  'onboarded': instance.onboarded,
  'kitLanguage': instance.kitLanguage,
  'leadSharingConsent': instance.leadSharingConsent,
  'consentAnsweredAt': instance.consentAnsweredAt?.toIso8601String(),
  'consentVersion': instance.consentVersion,
};

_AuthSession _$AuthSessionFromJson(Map<String, dynamic> json) => _AuthSession(
  accountId: json['accountId'] as String,
  email: json['email'] as String,
  role: json['role'] as String? ?? 'attendee',
  qrPayload: json['qrPayload'] as String?,
  ticketType: json['ticketType'] as String?,
  contactCode: json['contactCode'] as String?,
  companyName: json['companyName'] as String?,
  standNo: json['standNo'] as String?,
  leadConsentSource: json['leadConsentSource'] as String?,
  features:
      (json['features'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as bool),
      ) ??
      const <String, bool>{},
);

Map<String, dynamic> _$AuthSessionToJson(_AuthSession instance) =>
    <String, dynamic>{
      'accountId': instance.accountId,
      'email': instance.email,
      'role': instance.role,
      'qrPayload': instance.qrPayload,
      'ticketType': instance.ticketType,
      'contactCode': instance.contactCode,
      'companyName': instance.companyName,
      'standNo': instance.standNo,
      'leadConsentSource': instance.leadConsentSource,
      'features': instance.features,
    };
