part of 'currency_converter_bloc.dart';

T _$identity<T>(T value) => value;
mixin _$CurrencyConverterEvent {
  int get type;
  String get cryptoCurrencyId;
  String get fiatCurrencyId;
  double get amount;
  String get amountCurrencyId;
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CurrencyConverterEventCopyWith<CurrencyConverterEvent> get copyWith =>
      _$CurrencyConverterEventCopyWithImpl<CurrencyConverterEvent>(
        this as CurrencyConverterEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CurrencyConverterEvent &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.cryptoCurrencyId, cryptoCurrencyId) ||
                other.cryptoCurrencyId == cryptoCurrencyId) &&
            (identical(other.fiatCurrencyId, fiatCurrencyId) ||
                other.fiatCurrencyId == fiatCurrencyId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.amountCurrencyId, amountCurrencyId) ||
                other.amountCurrencyId == amountCurrencyId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    cryptoCurrencyId,
    fiatCurrencyId,
    amount,
    amountCurrencyId,
  );

  @override
  String toString() {
    return 'CurrencyConverterEvent(type: $type, cryptoCurrencyId: $cryptoCurrencyId, fiatCurrencyId: $fiatCurrencyId, amount: $amount, amountCurrencyId: $amountCurrencyId)';
  }
}

abstract mixin class $CurrencyConverterEventCopyWith<$Res> {
  factory $CurrencyConverterEventCopyWith(
    CurrencyConverterEvent value,
    $Res Function(CurrencyConverterEvent) _then,
  ) = _$CurrencyConverterEventCopyWithImpl;
  @useResult
  $Res call({
    int type,
    String cryptoCurrencyId,
    String fiatCurrencyId,
    double amount,
    String amountCurrencyId,
  });
}

class _$CurrencyConverterEventCopyWithImpl<$Res>
    implements $CurrencyConverterEventCopyWith<$Res> {
  _$CurrencyConverterEventCopyWithImpl(this._self, this._then);

  final CurrencyConverterEvent _self;
  final $Res Function(CurrencyConverterEvent) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? cryptoCurrencyId = null,
    Object? fiatCurrencyId = null,
    Object? amount = null,
    Object? amountCurrencyId = null,
  }) {
    return _then(
      _self.copyWith(
        type: null == type ? _self.type : type as int,
        cryptoCurrencyId: null == cryptoCurrencyId
            ? _self.cryptoCurrencyId
            : cryptoCurrencyId as String,
        fiatCurrencyId: null == fiatCurrencyId
            ? _self.fiatCurrencyId
            : fiatCurrencyId as String,
        amount: null == amount ? _self.amount : amount as double,
        amountCurrencyId: null == amountCurrencyId
            ? _self.amountCurrencyId
            : amountCurrencyId as String,
      ),
    );
  }
}

extension CurrencyConverterEventPatterns on CurrencyConverterEvent {
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_FetchRecommendation value)? fetchRecommendation,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FetchRecommendation() when fetchRecommendation != null:
        return fetchRecommendation(_that);
      case _:
        return orElse();
    }
  }

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_FetchRecommendation value) fetchRecommendation,
  }) {
    final _that = this;
    switch (_that) {
      case _FetchRecommendation():
        return fetchRecommendation(_that);
    }
  }

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_FetchRecommendation value)? fetchRecommendation,
  }) {
    final _that = this;
    switch (_that) {
      case _FetchRecommendation() when fetchRecommendation != null:
        return fetchRecommendation(_that);
      case _:
        return null;
    }
  }

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      int type,
      String cryptoCurrencyId,
      String fiatCurrencyId,
      double amount,
      String amountCurrencyId,
    )?
    fetchRecommendation,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FetchRecommendation() when fetchRecommendation != null:
        return fetchRecommendation(
          _that.type,
          _that.cryptoCurrencyId,
          _that.fiatCurrencyId,
          _that.amount,
          _that.amountCurrencyId,
        );
      case _:
        return orElse();
    }
  }

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      int type,
      String cryptoCurrencyId,
      String fiatCurrencyId,
      double amount,
      String amountCurrencyId,
    )
    fetchRecommendation,
  }) {
    final _that = this;
    switch (_that) {
      case _FetchRecommendation():
        return fetchRecommendation(
          _that.type,
          _that.cryptoCurrencyId,
          _that.fiatCurrencyId,
          _that.amount,
          _that.amountCurrencyId,
        );
    }
  }

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      int type,
      String cryptoCurrencyId,
      String fiatCurrencyId,
      double amount,
      String amountCurrencyId,
    )?
    fetchRecommendation,
  }) {
    final _that = this;
    switch (_that) {
      case _FetchRecommendation() when fetchRecommendation != null:
        return fetchRecommendation(
          _that.type,
          _that.cryptoCurrencyId,
          _that.fiatCurrencyId,
          _that.amount,
          _that.amountCurrencyId,
        );
      case _:
        return null;
    }
  }
}

class _FetchRecommendation implements CurrencyConverterEvent {
  const _FetchRecommendation({
    required this.type,
    required this.cryptoCurrencyId,
    required this.fiatCurrencyId,
    required this.amount,
    required this.amountCurrencyId,
  });

  @override
  final int type;
  @override
  final String cryptoCurrencyId;
  @override
  final String fiatCurrencyId;
  @override
  final double amount;
  @override
  final String amountCurrencyId;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FetchRecommendationCopyWith<_FetchRecommendation> get copyWith =>
      __$FetchRecommendationCopyWithImpl<_FetchRecommendation>(
        this,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FetchRecommendation &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.cryptoCurrencyId, cryptoCurrencyId) ||
                other.cryptoCurrencyId == cryptoCurrencyId) &&
            (identical(other.fiatCurrencyId, fiatCurrencyId) ||
                other.fiatCurrencyId == fiatCurrencyId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.amountCurrencyId, amountCurrencyId) ||
                other.amountCurrencyId == amountCurrencyId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    cryptoCurrencyId,
    fiatCurrencyId,
    amount,
    amountCurrencyId,
  );

  @override
  String toString() {
    return 'CurrencyConverterEvent.fetchRecommendation(type: $type, cryptoCurrencyId: $cryptoCurrencyId, fiatCurrencyId: $fiatCurrencyId, amount: $amount, amountCurrencyId: $amountCurrencyId)';
  }
}

abstract mixin class _$FetchRecommendationCopyWith<$Res>
    implements $CurrencyConverterEventCopyWith<$Res> {
  factory _$FetchRecommendationCopyWith(
    _FetchRecommendation value,
    $Res Function(_FetchRecommendation) _then,
  ) = __$FetchRecommendationCopyWithImpl;
  @override
  @useResult
  $Res call({
    int type,
    String cryptoCurrencyId,
    String fiatCurrencyId,
    double amount,
    String amountCurrencyId,
  });
}

class __$FetchRecommendationCopyWithImpl<$Res>
    implements _$FetchRecommendationCopyWith<$Res> {
  __$FetchRecommendationCopyWithImpl(this._self, this._then);

  final _FetchRecommendation _self;
  final $Res Function(_FetchRecommendation) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? cryptoCurrencyId = null,
    Object? fiatCurrencyId = null,
    Object? amount = null,
    Object? amountCurrencyId = null,
  }) {
    return _then(
      _FetchRecommendation(
        type: null == type ? _self.type : type as int,
        cryptoCurrencyId: null == cryptoCurrencyId
            ? _self.cryptoCurrencyId
            : cryptoCurrencyId as String,
        fiatCurrencyId: null == fiatCurrencyId
            ? _self.fiatCurrencyId
            : fiatCurrencyId as String,
        amount: null == amount ? _self.amount : amount as double,
        amountCurrencyId: null == amountCurrencyId
            ? _self.amountCurrencyId
            : amountCurrencyId as String,
      ),
    );
  }
}

mixin _$CurrencyConverterState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CurrencyConverterState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CurrencyConverterState()';
  }
}

class $CurrencyConverterStateCopyWith<$Res> {
  $CurrencyConverterStateCopyWith(
    CurrencyConverterState _,
    $Res Function(CurrencyConverterState) __,
  );
}

extension CurrencyConverterStatePatterns on CurrencyConverterState {
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Loading value)? loading,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Loading() when loading != null:
        return loading(_that);
      case _Loaded() when loaded != null:
        return loaded(_that);
      case _Error() when error != null:
        return error(_that);
      case _:
        return orElse();
    }
  }

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Loading value) loading,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Error value) error,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial(_that);
      case _Loading():
        return loading(_that);
      case _Loaded():
        return loaded(_that);
      case _Error():
        return error(_that);
    }
  }

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Loading value)? loading,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Error value)? error,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial(_that);
      case _Loading() when loading != null:
        return loading(_that);
      case _Loaded() when loaded != null:
        return loaded(_that);
      case _Error() when error != null:
        return error(_that);
      case _:
        return null;
    }
  }

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(ConversionRecommendation recommendation)? loaded,
    TResult Function(Failure failure)? error,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _Loading() when loading != null:
        return loading();
      case _Loaded() when loaded != null:
        return loaded(_that.recommendation);
      case _Error() when error != null:
        return error(_that.failure);
      case _:
        return orElse();
    }
  }

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(ConversionRecommendation recommendation) loaded,
    required TResult Function(Failure failure) error,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial():
        return initial();
      case _Loading():
        return loading();
      case _Loaded():
        return loaded(_that.recommendation);
      case _Error():
        return error(_that.failure);
    }
  }

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(ConversionRecommendation recommendation)? loaded,
    TResult? Function(Failure failure)? error,
  }) {
    final _that = this;
    switch (_that) {
      case _Initial() when initial != null:
        return initial();
      case _Loading() when loading != null:
        return loading();
      case _Loaded() when loaded != null:
        return loaded(_that.recommendation);
      case _Error() when error != null:
        return error(_that.failure);
      case _:
        return null;
    }
  }
}

class _Initial implements CurrencyConverterState {
  const _Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CurrencyConverterState.initial()';
  }
}

class _Loading implements CurrencyConverterState {
  const _Loading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Loading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CurrencyConverterState.loading()';
  }
}

class _Loaded implements CurrencyConverterState {
  const _Loaded({required this.recommendation});

  final ConversionRecommendation recommendation;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoadedCopyWith<_Loaded> get copyWith =>
      __$LoadedCopyWithImpl<_Loaded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Loaded &&
            (identical(other.recommendation, recommendation) ||
                other.recommendation == recommendation));
  }

  @override
  int get hashCode => Object.hash(runtimeType, recommendation);

  @override
  String toString() {
    return 'CurrencyConverterState.loaded(recommendation: $recommendation)';
  }
}

abstract mixin class _$LoadedCopyWith<$Res>
    implements $CurrencyConverterStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) =
      __$LoadedCopyWithImpl;
  @useResult
  $Res call({ConversionRecommendation recommendation});
}

class __$LoadedCopyWithImpl<$Res> implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

  @pragma('vm:prefer-inline')
  $Res call({Object? recommendation = null}) {
    return _then(
      _Loaded(
        recommendation: null == recommendation
            ? _self.recommendation
            : recommendation as ConversionRecommendation,
      ),
    );
  }
}

class _Error implements CurrencyConverterState {
  const _Error({required this.failure});

  final Failure failure;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ErrorCopyWith<_Error> get copyWith =>
      __$ErrorCopyWithImpl<_Error>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Error &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @override
  String toString() {
    return 'CurrencyConverterState.error(failure: $failure)';
  }
}

abstract mixin class _$ErrorCopyWith<$Res>
    implements $CurrencyConverterStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) =
      __$ErrorCopyWithImpl;
  @useResult
  $Res call({Failure failure});
}

class __$ErrorCopyWithImpl<$Res> implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

  @pragma('vm:prefer-inline')
  $Res call({Object? failure = null}) {
    return _then(
      _Error(failure: null == failure ? _self.failure : failure as Failure),
    );
  }
}
