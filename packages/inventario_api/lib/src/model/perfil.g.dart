// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perfil.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const Perfil _$admin = const Perfil._('admin');
const Perfil _$gestor = const Perfil._('gestor');
const Perfil _$inventariante = const Perfil._('inventariante');
const Perfil _$fiscal = const Perfil._('fiscal');

Perfil _$valueOf(String name) {
  switch (name) {
    case 'admin':
      return _$admin;
    case 'gestor':
      return _$gestor;
    case 'inventariante':
      return _$inventariante;
    case 'fiscal':
      return _$fiscal;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<Perfil> _$values = BuiltSet<Perfil>(const <Perfil>[
  _$admin,
  _$gestor,
  _$inventariante,
  _$fiscal,
]);

class _$PerfilMeta {
  const _$PerfilMeta();
  Perfil get admin => _$admin;
  Perfil get gestor => _$gestor;
  Perfil get inventariante => _$inventariante;
  Perfil get fiscal => _$fiscal;
  Perfil valueOf(String name) => _$valueOf(name);
  BuiltSet<Perfil> get values => _$values;
}

mixin _$PerfilMixin {
  // ignore: non_constant_identifier_names
  _$PerfilMeta get Perfil => const _$PerfilMeta();
}

Serializer<Perfil> _$perfilSerializer = _$PerfilSerializer();

class _$PerfilSerializer implements PrimitiveSerializer<Perfil> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'admin': 'admin',
    'gestor': 'gestor',
    'inventariante': 'inventariante',
    'fiscal': 'fiscal',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'admin': 'admin',
    'gestor': 'gestor',
    'inventariante': 'inventariante',
    'fiscal': 'fiscal',
  };

  @override
  final Iterable<Type> types = const <Type>[Perfil];
  @override
  final String wireName = 'Perfil';

  @override
  Object serialize(
    Serializers serializers,
    Perfil object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  Perfil deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => Perfil.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
