// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'padrao_captura.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PadraoCaptura _$setores = const PadraoCaptura._('setores');
const PadraoCaptura _$panorama = const PadraoCaptura._('panorama');
const PadraoCaptura _$cantos = const PadraoCaptura._('cantos');
const PadraoCaptura _$video = const PadraoCaptura._('video');

PadraoCaptura _$valueOf(String name) {
  switch (name) {
    case 'setores':
      return _$setores;
    case 'panorama':
      return _$panorama;
    case 'cantos':
      return _$cantos;
    case 'video':
      return _$video;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PadraoCaptura> _$values = BuiltSet<PadraoCaptura>(
  const <PadraoCaptura>[_$setores, _$panorama, _$cantos, _$video],
);

class _$PadraoCapturaMeta {
  const _$PadraoCapturaMeta();
  PadraoCaptura get setores => _$setores;
  PadraoCaptura get panorama => _$panorama;
  PadraoCaptura get cantos => _$cantos;
  PadraoCaptura get video => _$video;
  PadraoCaptura valueOf(String name) => _$valueOf(name);
  BuiltSet<PadraoCaptura> get values => _$values;
}

mixin _$PadraoCapturaMixin {
  // ignore: non_constant_identifier_names
  _$PadraoCapturaMeta get PadraoCaptura => const _$PadraoCapturaMeta();
}

Serializer<PadraoCaptura> _$padraoCapturaSerializer =
    _$PadraoCapturaSerializer();

class _$PadraoCapturaSerializer implements PrimitiveSerializer<PadraoCaptura> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'setores': 'setores',
    'panorama': 'panorama',
    'cantos': 'cantos',
    'video': 'video',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'setores': 'setores',
    'panorama': 'panorama',
    'cantos': 'cantos',
    'video': 'video',
  };

  @override
  final Iterable<Type> types = const <Type>[PadraoCaptura];
  @override
  final String wireName = 'PadraoCaptura';

  @override
  Object serialize(
    Serializers serializers,
    PadraoCaptura object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PadraoCaptura deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PadraoCaptura.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
