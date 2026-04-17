// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'currency_converter_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CurrencyConverterEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyConverterEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyConverterEvent()';
}


}

/// @nodoc
class $CurrencyConverterEventCopyWith<$Res>  {
$CurrencyConverterEventCopyWith(CurrencyConverterEvent _, $Res Function(CurrencyConverterEvent) __);
}


/// Adds pattern-matching-related methods to [CurrencyConverterEvent].
extension CurrencyConverterEventPatterns on CurrencyConverterEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchRecommendation value)?  fetchRecommendation,TResult Function( _Reset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchRecommendation() when fetchRecommendation != null:
return fetchRecommendation(_that);case _Reset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchRecommendation value)  fetchRecommendation,required TResult Function( _Reset value)  reset,}){
final _that = this;
switch (_that) {
case _FetchRecommendation():
return fetchRecommendation(_that);case _Reset():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchRecommendation value)?  fetchRecommendation,TResult? Function( _Reset value)?  reset,}){
final _that = this;
switch (_that) {
case _FetchRecommendation() when fetchRecommendation != null:
return fetchRecommendation(_that);case _Reset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int type,  String cryptoCurrencyId,  String fiatCurrencyId,  double amount,  String amountCurrencyId)?  fetchRecommendation,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchRecommendation() when fetchRecommendation != null:
return fetchRecommendation(_that.type,_that.cryptoCurrencyId,_that.fiatCurrencyId,_that.amount,_that.amountCurrencyId);case _Reset() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int type,  String cryptoCurrencyId,  String fiatCurrencyId,  double amount,  String amountCurrencyId)  fetchRecommendation,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case _FetchRecommendation():
return fetchRecommendation(_that.type,_that.cryptoCurrencyId,_that.fiatCurrencyId,_that.amount,_that.amountCurrencyId);case _Reset():
return reset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int type,  String cryptoCurrencyId,  String fiatCurrencyId,  double amount,  String amountCurrencyId)?  fetchRecommendation,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case _FetchRecommendation() when fetchRecommendation != null:
return fetchRecommendation(_that.type,_that.cryptoCurrencyId,_that.fiatCurrencyId,_that.amount,_that.amountCurrencyId);case _Reset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class _FetchRecommendation implements CurrencyConverterEvent {
  const _FetchRecommendation({required this.type, required this.cryptoCurrencyId, required this.fiatCurrencyId, required this.amount, required this.amountCurrencyId});
  

 final  int type;
 final  String cryptoCurrencyId;
 final  String fiatCurrencyId;
 final  double amount;
 final  String amountCurrencyId;

/// Create a copy of CurrencyConverterEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchRecommendationCopyWith<_FetchRecommendation> get copyWith => __$FetchRecommendationCopyWithImpl<_FetchRecommendation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchRecommendation&&(identical(other.type, type) || other.type == type)&&(identical(other.cryptoCurrencyId, cryptoCurrencyId) || other.cryptoCurrencyId == cryptoCurrencyId)&&(identical(other.fiatCurrencyId, fiatCurrencyId) || other.fiatCurrencyId == fiatCurrencyId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.amountCurrencyId, amountCurrencyId) || other.amountCurrencyId == amountCurrencyId));
}


@override
int get hashCode => Object.hash(runtimeType,type,cryptoCurrencyId,fiatCurrencyId,amount,amountCurrencyId);

@override
String toString() {
  return 'CurrencyConverterEvent.fetchRecommendation(type: $type, cryptoCurrencyId: $cryptoCurrencyId, fiatCurrencyId: $fiatCurrencyId, amount: $amount, amountCurrencyId: $amountCurrencyId)';
}


}

/// @nodoc
abstract mixin class _$FetchRecommendationCopyWith<$Res> implements $CurrencyConverterEventCopyWith<$Res> {
  factory _$FetchRecommendationCopyWith(_FetchRecommendation value, $Res Function(_FetchRecommendation) _then) = __$FetchRecommendationCopyWithImpl;
@useResult
$Res call({
 int type, String cryptoCurrencyId, String fiatCurrencyId, double amount, String amountCurrencyId
});




}
/// @nodoc
class __$FetchRecommendationCopyWithImpl<$Res>
    implements _$FetchRecommendationCopyWith<$Res> {
  __$FetchRecommendationCopyWithImpl(this._self, this._then);

  final _FetchRecommendation _self;
  final $Res Function(_FetchRecommendation) _then;

/// Create a copy of CurrencyConverterEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,Object? cryptoCurrencyId = null,Object? fiatCurrencyId = null,Object? amount = null,Object? amountCurrencyId = null,}) {
  return _then(_FetchRecommendation(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,cryptoCurrencyId: null == cryptoCurrencyId ? _self.cryptoCurrencyId : cryptoCurrencyId // ignore: cast_nullable_to_non_nullable
as String,fiatCurrencyId: null == fiatCurrencyId ? _self.fiatCurrencyId : fiatCurrencyId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,amountCurrencyId: null == amountCurrencyId ? _self.amountCurrencyId : amountCurrencyId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Reset implements CurrencyConverterEvent {
  const _Reset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyConverterEvent.reset()';
}


}




/// @nodoc
mixin _$CurrencyConverterState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrencyConverterState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyConverterState()';
}


}

/// @nodoc
class $CurrencyConverterStateCopyWith<$Res>  {
$CurrencyConverterStateCopyWith(CurrencyConverterState _, $Res Function(CurrencyConverterState) __);
}


/// Adds pattern-matching-related methods to [CurrencyConverterState].
extension CurrencyConverterStatePatterns on CurrencyConverterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Error():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ConversionRecommendation recommendation)?  loaded,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.recommendation);case _Error() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ConversionRecommendation recommendation)  loaded,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.recommendation);case _Error():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ConversionRecommendation recommendation)?  loaded,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.recommendation);case _Error() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements CurrencyConverterState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyConverterState.initial()';
}


}




/// @nodoc


class _Loading implements CurrencyConverterState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CurrencyConverterState.loading()';
}


}




/// @nodoc


class _Loaded implements CurrencyConverterState {
  const _Loaded({required this.recommendation});
  

 final  ConversionRecommendation recommendation;

/// Create a copy of CurrencyConverterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&(identical(other.recommendation, recommendation) || other.recommendation == recommendation));
}


@override
int get hashCode => Object.hash(runtimeType,recommendation);

@override
String toString() {
  return 'CurrencyConverterState.loaded(recommendation: $recommendation)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $CurrencyConverterStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 ConversionRecommendation recommendation
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of CurrencyConverterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? recommendation = null,}) {
  return _then(_Loaded(
recommendation: null == recommendation ? _self.recommendation : recommendation // ignore: cast_nullable_to_non_nullable
as ConversionRecommendation,
  ));
}


}

/// @nodoc


class _Error implements CurrencyConverterState {
  const _Error({required this.failure});
  

 final  Failure failure;

/// Create a copy of CurrencyConverterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'CurrencyConverterState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $CurrencyConverterStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of CurrencyConverterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_Error(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
