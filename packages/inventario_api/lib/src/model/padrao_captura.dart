//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'padrao_captura.g.dart';

class PadraoCaptura extends EnumClass {

  /// Variantes de captura testadas na seção 7.5 do documento.
  @BuiltValueEnumConst(wireName: r'setores')
  static const PadraoCaptura setores = _$setores;
  /// Variantes de captura testadas na seção 7.5 do documento.
  @BuiltValueEnumConst(wireName: r'panorama')
  static const PadraoCaptura panorama = _$panorama;
  /// Variantes de captura testadas na seção 7.5 do documento.
  @BuiltValueEnumConst(wireName: r'cantos')
  static const PadraoCaptura cantos = _$cantos;
  /// Variantes de captura testadas na seção 7.5 do documento.
  @BuiltValueEnumConst(wireName: r'video')
  static const PadraoCaptura video = _$video;

  static Serializer<PadraoCaptura> get serializer => _$padraoCapturaSerializer;

  const PadraoCaptura._(String name): super(name);

  static BuiltSet<PadraoCaptura> get values => _$values;
  static PadraoCaptura valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class PadraoCapturaMixin = Object with _$PadraoCapturaMixin;

