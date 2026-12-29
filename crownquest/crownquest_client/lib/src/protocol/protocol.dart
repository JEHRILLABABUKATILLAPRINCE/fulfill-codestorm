/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'activity_event.dart' as _iwse5pgb;
import 'chat_message.dart' as _ivuncx2e;
import 'game_exception.dart' as _iva62vub;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'quest_mission.dart' as _is484629;
import 'village.dart' as _i4h1xuhc;
import 'village_member.dart' as _irglb486;
import 'village_snapshot.dart' as _i016rnhr;
export 'activity_event.dart';
export 'chat_message.dart';
export 'game_exception.dart';
export 'greetings/greeting.dart';
export 'quest_mission.dart';
export 'village.dart';
export 'village_member.dart';
export 'village_snapshot.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iwse5pgb.ActivityEvent>,
          _isc.getType<_ivuncx2e.ChatMessage>,
          _isc.getType<_iva62vub.GameException>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_is484629.QuestMission>,
          _isc.getType<_i4h1xuhc.Village>,
          _isc.getType<_irglb486.VillageMember>,
          _isc.getType<_i016rnhr.VillageSnapshot>,
          _isc.getType<_iwse5pgb.ActivityEvent?>,
          _isc.getType<_ivuncx2e.ChatMessage?>,
          _isc.getType<_iva62vub.GameException?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_is484629.QuestMission?>,
          _isc.getType<_i4h1xuhc.Village?>,
          _isc.getType<_irglb486.VillageMember?>,
          _isc.getType<_i016rnhr.VillageSnapshot?>,
          _isc.getType<List<_irglb486.VillageMember>>,
          _isc.getType<List<_is484629.QuestMission>>,
          _isc.getType<List<_iwse5pgb.ActivityEvent>>,
          _isc.getType<List<_ivuncx2e.ChatMessage>>,
        ],
        modules: const [],
        classNames: const [
          'ActivityEvent',
          'ChatMessage',
          'GameException',
          'Greeting',
          'QuestMission',
          'Village',
          'VillageMember',
          'VillageSnapshot',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iwse5pgb.ActivityEvent) {
      return _iwse5pgb.ActivityEvent.fromJson(data) as T;
    }
    if (t == _ivuncx2e.ChatMessage) {
      return _ivuncx2e.ChatMessage.fromJson(data) as T;
    }
    if (t == _iva62vub.GameException) {
      return _iva62vub.GameException.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is484629.QuestMission) {
      return _is484629.QuestMission.fromJson(data) as T;
    }
    if (t == _i4h1xuhc.Village) {
      return _i4h1xuhc.Village.fromJson(data) as T;
    }
    if (t == _irglb486.VillageMember) {
      return _irglb486.VillageMember.fromJson(data) as T;
    }
    if (t == _i016rnhr.VillageSnapshot) {
      return _i016rnhr.VillageSnapshot.fromJson(data) as T;
    }
    if (t == _isc.getType<_iwse5pgb.ActivityEvent?>()) {
      return (data != null ? _iwse5pgb.ActivityEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivuncx2e.ChatMessage?>()) {
      return (data != null ? _ivuncx2e.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iva62vub.GameException?>()) {
      return (data != null ? _iva62vub.GameException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is484629.QuestMission?>()) {
      return (data != null ? _is484629.QuestMission.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4h1xuhc.Village?>()) {
      return (data != null ? _i4h1xuhc.Village.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irglb486.VillageMember?>()) {
      return (data != null ? _irglb486.VillageMember.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i016rnhr.VillageSnapshot?>()) {
      return (data != null ? _i016rnhr.VillageSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == List<_irglb486.VillageMember>) {
      return (data as List)
              .map((e) => deserialize<_irglb486.VillageMember>(e))
              .toList()
          as T;
    }
    if (t == List<_is484629.QuestMission>) {
      return (data as List)
              .map((e) => deserialize<_is484629.QuestMission>(e))
              .toList()
          as T;
    }
    if (t == List<_iwse5pgb.ActivityEvent>) {
      return (data as List)
              .map((e) => deserialize<_iwse5pgb.ActivityEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ivuncx2e.ChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ivuncx2e.ChatMessage>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iwse5pgb.ActivityEvent => 'ActivityEvent',
      _ivuncx2e.ChatMessage => 'ChatMessage',
      _iva62vub.GameException => 'GameException',
      _izw8z7ou.Greeting => 'Greeting',
      _is484629.QuestMission => 'QuestMission',
      _i4h1xuhc.Village => 'Village',
      _irglb486.VillageMember => 'VillageMember',
      _i016rnhr.VillageSnapshot => 'VillageSnapshot',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('crownquest.', '');
    }

    switch (data) {
      case _iwse5pgb.ActivityEvent():
        return 'ActivityEvent';
      case _ivuncx2e.ChatMessage():
        return 'ChatMessage';
      case _iva62vub.GameException():
        return 'GameException';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _is484629.QuestMission():
        return 'QuestMission';
      case _i4h1xuhc.Village():
        return 'Village';
      case _irglb486.VillageMember():
        return 'VillageMember';
      case _i016rnhr.VillageSnapshot():
        return 'VillageSnapshot';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActivityEvent') {
      return deserialize<_iwse5pgb.ActivityEvent>(data['data']);
    }
    if (dataClassName == 'ChatMessage') {
      return deserialize<_ivuncx2e.ChatMessage>(data['data']);
    }
    if (dataClassName == 'GameException') {
      return deserialize<_iva62vub.GameException>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'QuestMission') {
      return deserialize<_is484629.QuestMission>(data['data']);
    }
    if (dataClassName == 'Village') {
      return deserialize<_i4h1xuhc.Village>(data['data']);
    }
    if (dataClassName == 'VillageMember') {
      return deserialize<_irglb486.VillageMember>(data['data']);
    }
    if (dataClassName == 'VillageSnapshot') {
      return deserialize<_i016rnhr.VillageSnapshot>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'crownquest';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
