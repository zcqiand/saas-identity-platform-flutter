// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_users_list_sys_users200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AdminUsersListSysUsers200Response
    extends AdminUsersListSysUsers200Response {
  @override
  final BuiltList<SysUser> items;
  @override
  final int page;
  @override
  final int pageSize;
  @override
  final int total;

  factory _$AdminUsersListSysUsers200Response([
    void Function(AdminUsersListSysUsers200ResponseBuilder)? updates,
  ]) => (AdminUsersListSysUsers200ResponseBuilder()..update(updates))._build();

  _$AdminUsersListSysUsers200Response._({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.total,
  }) : super._();
  @override
  AdminUsersListSysUsers200Response rebuild(
    void Function(AdminUsersListSysUsers200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AdminUsersListSysUsers200ResponseBuilder toBuilder() =>
      AdminUsersListSysUsers200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AdminUsersListSysUsers200Response &&
        items == other.items &&
        page == other.page &&
        pageSize == other.pageSize &&
        total == other.total;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, pageSize.hashCode);
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AdminUsersListSysUsers200Response')
          ..add('items', items)
          ..add('page', page)
          ..add('pageSize', pageSize)
          ..add('total', total))
        .toString();
  }
}

class AdminUsersListSysUsers200ResponseBuilder
    implements
        Builder<
          AdminUsersListSysUsers200Response,
          AdminUsersListSysUsers200ResponseBuilder
        > {
  _$AdminUsersListSysUsers200Response? _$v;

  ListBuilder<SysUser>? _items;
  ListBuilder<SysUser> get items => _$this._items ??= ListBuilder<SysUser>();
  set items(ListBuilder<SysUser>? items) => _$this._items = items;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _pageSize;
  int? get pageSize => _$this._pageSize;
  set pageSize(int? pageSize) => _$this._pageSize = pageSize;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  AdminUsersListSysUsers200ResponseBuilder() {
    AdminUsersListSysUsers200Response._defaults(this);
  }

  AdminUsersListSysUsers200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _page = $v.page;
      _pageSize = $v.pageSize;
      _total = $v.total;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AdminUsersListSysUsers200Response other) {
    _$v = other as _$AdminUsersListSysUsers200Response;
  }

  @override
  void update(
    void Function(AdminUsersListSysUsers200ResponseBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  AdminUsersListSysUsers200Response build() => _build();

  _$AdminUsersListSysUsers200Response _build() {
    _$AdminUsersListSysUsers200Response _$result;
    try {
      _$result =
          _$v ??
          _$AdminUsersListSysUsers200Response._(
            items: items.build(),
            page: BuiltValueNullFieldError.checkNotNull(
              page,
              r'AdminUsersListSysUsers200Response',
              'page',
            ),
            pageSize: BuiltValueNullFieldError.checkNotNull(
              pageSize,
              r'AdminUsersListSysUsers200Response',
              'pageSize',
            ),
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'AdminUsersListSysUsers200Response',
              'total',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AdminUsersListSysUsers200Response',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
