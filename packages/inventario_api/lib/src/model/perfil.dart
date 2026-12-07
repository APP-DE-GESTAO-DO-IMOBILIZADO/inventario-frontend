//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'perfil.g.dart';

class Perfil extends EnumClass {

  /// RF-12. Admin = equipe da Carrera; os outros = por empresa vinculada.
  @BuiltValueEnumConst(wireName: r'admin')
  static const Perfil admin = _$admin;
  /// RF-12. Admin = equipe da Carrera; os outros = por empresa vinculada.
  @BuiltValueEnumConst(wireName: r'gestor')
  static const Perfil gestor = _$gestor;
  /// RF-12. Admin = equipe da Carrera; os outros = por empresa vinculada.
  @BuiltValueEnumConst(wireName: r'inventariante')
  static const Perfil inventariante = _$inventariante;
  /// RF-12. Admin = equipe da Carrera; os outros = por empresa vinculada.
  @BuiltValueEnumConst(wireName: r'fiscal')
  static const Perfil fiscal = _$fiscal;

  static Serializer<Perfil> get serializer => _$perfilSerializer;

  const Perfil._(String name): super(name);

  static BuiltSet<Perfil> get values => _$values;
  static Perfil valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class PerfilMixin = Object with _$PerfilMixin;

