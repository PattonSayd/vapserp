// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_exception.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppException {

 String? get message;
/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppExceptionCopyWith<AppException> get copyWith => _$AppExceptionCopyWithImpl<AppException>(this as AppException, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppException&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AppException(message: $message)';
}


}

/// @nodoc
abstract mixin class $AppExceptionCopyWith<$Res>  {
  factory $AppExceptionCopyWith(AppException value, $Res Function(AppException) _then) = _$AppExceptionCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AppExceptionCopyWithImpl<$Res>
    implements $AppExceptionCopyWith<$Res> {
  _$AppExceptionCopyWithImpl(this._self, this._then);

  final AppException _self;
  final $Res Function(AppException) _then;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message! : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppException].
extension AppExceptionPatterns on AppException {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ServerException value)?  serverException,TResult Function( DomainException value)?  domainException,TResult Function( InternalException value)?  internalException,TResult Function( SuppressException value)?  suppressException,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ServerException() when serverException != null:
return serverException(_that);case DomainException() when domainException != null:
return domainException(_that);case InternalException() when internalException != null:
return internalException(_that);case SuppressException() when suppressException != null:
return suppressException(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ServerException value)  serverException,required TResult Function( DomainException value)  domainException,required TResult Function( InternalException value)  internalException,required TResult Function( SuppressException value)  suppressException,}){
final _that = this;
switch (_that) {
case ServerException():
return serverException(_that);case DomainException():
return domainException(_that);case InternalException():
return internalException(_that);case SuppressException():
return suppressException(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ServerException value)?  serverException,TResult? Function( DomainException value)?  domainException,TResult? Function( InternalException value)?  internalException,TResult? Function( SuppressException value)?  suppressException,}){
final _that = this;
switch (_that) {
case ServerException() when serverException != null:
return serverException(_that);case DomainException() when domainException != null:
return domainException(_that);case InternalException() when internalException != null:
return internalException(_that);case SuppressException() when suppressException != null:
return suppressException(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ServerExceptionType type,  String? message,  int? code)?  serverException,TResult Function( DomainExceptionType type,  String? message,  int? code)?  domainException,TResult Function( InternalExceptionType type,  String? message)?  internalException,TResult Function( String message,  dynamic error)?  suppressException,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ServerException() when serverException != null:
return serverException(_that.type,_that.message,_that.code);case DomainException() when domainException != null:
return domainException(_that.type,_that.message,_that.code);case InternalException() when internalException != null:
return internalException(_that.type,_that.message);case SuppressException() when suppressException != null:
return suppressException(_that.message,_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ServerExceptionType type,  String? message,  int? code)  serverException,required TResult Function( DomainExceptionType type,  String? message,  int? code)  domainException,required TResult Function( InternalExceptionType type,  String? message)  internalException,required TResult Function( String message,  dynamic error)  suppressException,}) {final _that = this;
switch (_that) {
case ServerException():
return serverException(_that.type,_that.message,_that.code);case DomainException():
return domainException(_that.type,_that.message,_that.code);case InternalException():
return internalException(_that.type,_that.message);case SuppressException():
return suppressException(_that.message,_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ServerExceptionType type,  String? message,  int? code)?  serverException,TResult? Function( DomainExceptionType type,  String? message,  int? code)?  domainException,TResult? Function( InternalExceptionType type,  String? message)?  internalException,TResult? Function( String message,  dynamic error)?  suppressException,}) {final _that = this;
switch (_that) {
case ServerException() when serverException != null:
return serverException(_that.type,_that.message,_that.code);case DomainException() when domainException != null:
return domainException(_that.type,_that.message,_that.code);case InternalException() when internalException != null:
return internalException(_that.type,_that.message);case SuppressException() when suppressException != null:
return suppressException(_that.message,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class ServerException implements AppException {
  const ServerException({required this.type, required this.message, this.code});
  

 final  ServerExceptionType type;
@override final  String? message;
 final  int? code;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerExceptionCopyWith<ServerException> get copyWith => _$ServerExceptionCopyWithImpl<ServerException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerException&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,type,message,code);

@override
String toString() {
  return 'AppException.serverException(type: $type, message: $message, code: $code)';
}


}

/// @nodoc
abstract mixin class $ServerExceptionCopyWith<$Res> implements $AppExceptionCopyWith<$Res> {
  factory $ServerExceptionCopyWith(ServerException value, $Res Function(ServerException) _then) = _$ServerExceptionCopyWithImpl;
@override @useResult
$Res call({
 ServerExceptionType type, String? message, int? code
});




}
/// @nodoc
class _$ServerExceptionCopyWithImpl<$Res>
    implements $ServerExceptionCopyWith<$Res> {
  _$ServerExceptionCopyWithImpl(this._self, this._then);

  final ServerException _self;
  final $Res Function(ServerException) _then;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? message = freezed,Object? code = freezed,}) {
  return _then(ServerException(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ServerExceptionType,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class DomainException implements AppException {
  const DomainException({required this.type, required this.message, this.code});
  

 final  DomainExceptionType type;
@override final  String? message;
 final  int? code;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DomainExceptionCopyWith<DomainException> get copyWith => _$DomainExceptionCopyWithImpl<DomainException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DomainException&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,type,message,code);

@override
String toString() {
  return 'AppException.domainException(type: $type, message: $message, code: $code)';
}


}

/// @nodoc
abstract mixin class $DomainExceptionCopyWith<$Res> implements $AppExceptionCopyWith<$Res> {
  factory $DomainExceptionCopyWith(DomainException value, $Res Function(DomainException) _then) = _$DomainExceptionCopyWithImpl;
@override @useResult
$Res call({
 DomainExceptionType type, String? message, int? code
});




}
/// @nodoc
class _$DomainExceptionCopyWithImpl<$Res>
    implements $DomainExceptionCopyWith<$Res> {
  _$DomainExceptionCopyWithImpl(this._self, this._then);

  final DomainException _self;
  final $Res Function(DomainException) _then;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? message = freezed,Object? code = freezed,}) {
  return _then(DomainException(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DomainExceptionType,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class InternalException implements AppException {
  const InternalException({required this.type, this.message});
  

 final  InternalExceptionType type;
@override final  String? message;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InternalExceptionCopyWith<InternalException> get copyWith => _$InternalExceptionCopyWithImpl<InternalException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InternalException&&(identical(other.type, type) || other.type == type)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,type,message);

@override
String toString() {
  return 'AppException.internalException(type: $type, message: $message)';
}


}

/// @nodoc
abstract mixin class $InternalExceptionCopyWith<$Res> implements $AppExceptionCopyWith<$Res> {
  factory $InternalExceptionCopyWith(InternalException value, $Res Function(InternalException) _then) = _$InternalExceptionCopyWithImpl;
@override @useResult
$Res call({
 InternalExceptionType type, String? message
});




}
/// @nodoc
class _$InternalExceptionCopyWithImpl<$Res>
    implements $InternalExceptionCopyWith<$Res> {
  _$InternalExceptionCopyWithImpl(this._self, this._then);

  final InternalException _self;
  final $Res Function(InternalException) _then;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? message = freezed,}) {
  return _then(InternalException(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as InternalExceptionType,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SuppressException implements AppException {
  const SuppressException({required this.message, this.error});
  

@override final  String message;
 final  dynamic error;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuppressExceptionCopyWith<SuppressException> get copyWith => _$SuppressExceptionCopyWithImpl<SuppressException>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuppressException&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'AppException.suppressException(message: $message, error: $error)';
}


}

/// @nodoc
abstract mixin class $SuppressExceptionCopyWith<$Res> implements $AppExceptionCopyWith<$Res> {
  factory $SuppressExceptionCopyWith(SuppressException value, $Res Function(SuppressException) _then) = _$SuppressExceptionCopyWithImpl;
@override @useResult
$Res call({
 String message, dynamic error
});




}
/// @nodoc
class _$SuppressExceptionCopyWithImpl<$Res>
    implements $SuppressExceptionCopyWith<$Res> {
  _$SuppressExceptionCopyWithImpl(this._self, this._then);

  final SuppressException _self;
  final $Res Function(SuppressException) _then;

/// Create a copy of AppException
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? error = freezed,}) {
  return _then(SuppressException(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
