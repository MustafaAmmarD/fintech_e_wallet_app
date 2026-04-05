import 'package:equatable/equatable.dart';
import '../data/exchange_models.dart';

abstract class ExchangeState extends Equatable {
  const ExchangeState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ExchangeInitial extends ExchangeState {}

/// Loading exchange rates
class ExchangeRatesLoading extends ExchangeState {}

/// Exchange rates loaded successfully
class ExchangeRatesLoaded extends ExchangeState {
  final List<ExchangeRateModel> rates;

  const ExchangeRatesLoaded(this.rates);

  @override
  List<Object?> get props => [rates];
}

/// Loading a quote (after the user taps Next)
class ExchangeQuoteLoading extends ExchangeState {}

/// Quote loaded successfully (show fee and total before confirm)
class ExchangeQuoteLoaded extends ExchangeState {
  final ExchangeQuoteModel quote;

  const ExchangeQuoteLoaded(this.quote);

  @override
  List<Object?> get props => [quote];
}

/// Executing the exchange (user tapped confirm)
class ExchangeExecuting extends ExchangeState {}

/// Exchange executed successfully
class ExchangeSuccess extends ExchangeState {
  final ExchangeResultModel result;

  const ExchangeSuccess(this.result);

  @override
  List<Object?> get props => [result];
}

/// Error occurred at any stage
class ExchangeError extends ExchangeState {
  final String message;

  const ExchangeError(this.message);

  @override
  List<Object?> get props => [message];
}
