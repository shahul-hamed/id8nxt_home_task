// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'visit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Visit _$VisitFromJson(Map<String, dynamic> json) => _Visit(
  id: json['id'] as String,
  shop: json['shop'] as String,
  outcome: $enumDecode(_$OutcomeEnumMap, json['outcome']),
  note: json['note'] as String,
  created: (json['created'] as num).toInt(),
  status:
      $enumDecodeNullable(_$StatusEnumMap, json['status']) ?? Status.pending,
  retries: (json['retries'] as num?)?.toInt() ?? 0,
  due: (json['due'] as num?)?.toInt(),
  error: json['error'] as String?,
  synced: (json['synced'] as num?)?.toInt(),
);

Map<String, dynamic> _$VisitToJson(_Visit instance) => <String, dynamic>{
  'id': instance.id,
  'shop': instance.shop,
  'outcome': _$OutcomeEnumMap[instance.outcome]!,
  'note': instance.note,
  'created': instance.created,
  'status': _$StatusEnumMap[instance.status]!,
  'retries': instance.retries,
  'due': instance.due,
  'error': instance.error,
  'synced': instance.synced,
};

const _$OutcomeEnumMap = {
  Outcome.order: 'order',
  Outcome.interested: 'interested',
  Outcome.followUp: 'followUp',
  Outcome.declined: 'declined',
  Outcome.closed: 'closed',
  Outcome.other: 'other',
};

const _$StatusEnumMap = {
  Status.pending: 'pending',
  Status.syncing: 'syncing',
  Status.synced: 'synced',
  Status.failed: 'failed',
};
