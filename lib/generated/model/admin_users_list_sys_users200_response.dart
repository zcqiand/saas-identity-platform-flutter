//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:saas_identity_platform_flutter/generated/model/sys_user.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'admin_users_list_sys_users200_response.g.dart';

/// AdminUsersListSysUsers200Response
///
/// Properties:
/// * [items]
/// * [page] - 页码，0 基（Spring Data Pageable）：首页 page=0。
/// * [pageSize] - 每页条数。
/// * [total]
@BuiltValue()
abstract class AdminUsersListSysUsers200Response
    implements
        Built<
          AdminUsersListSysUsers200Response,
          AdminUsersListSysUsers200ResponseBuilder
        > {
  @BuiltValueField(wireName: r'items')
  BuiltList<SysUser> get items;

  /// 页码，0 基（Spring Data Pageable）：首页 page=0。
  @BuiltValueField(wireName: r'page')
  int get page;

  /// 每页条数。
  @BuiltValueField(wireName: r'pageSize')
  int get pageSize;

  @BuiltValueField(wireName: r'total')
  int get total;

  AdminUsersListSysUsers200Response._();

  factory AdminUsersListSysUsers200Response([
    void updates(AdminUsersListSysUsers200ResponseBuilder b),
  ]) = _$AdminUsersListSysUsers200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AdminUsersListSysUsers200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AdminUsersListSysUsers200Response> get serializer =>
      _$AdminUsersListSysUsers200ResponseSerializer();
}

class _$AdminUsersListSysUsers200ResponseSerializer
    implements PrimitiveSerializer<AdminUsersListSysUsers200Response> {
  @override
  final Iterable<Type> types = const [
    AdminUsersListSysUsers200Response,
    _$AdminUsersListSysUsers200Response,
  ];

  @override
  final String wireName = r'AdminUsersListSysUsers200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AdminUsersListSysUsers200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(SysUser)]),
    );
    yield r'page';
    yield serializers.serialize(
      object.page,
      specifiedType: const FullType(int),
    );
    yield r'pageSize';
    yield serializers.serialize(
      object.pageSize,
      specifiedType: const FullType(int),
    );
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AdminUsersListSysUsers200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(
      serializers,
      object,
      specifiedType: specifiedType,
    ).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AdminUsersListSysUsers200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(SysUser)]),
          ) as BuiltList<SysUser>;
          result.items.replace(valueDes);
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'pageSize':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pageSize = valueDes;
          break;
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.total = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AdminUsersListSysUsers200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AdminUsersListSysUsers200ResponseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}
