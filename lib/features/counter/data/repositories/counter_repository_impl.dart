
import 'counter_repository.dart';

class CounterRepositoryImpl implements CounterRepository {
  int _counter = 0;

  @override
  int getCounter() => _counter;

  @override
  int increment() => ++_counter;

  @override
  int decrement() => --_counter;

  @override
  int reset() {
    _counter = 0;
    return _counter;
  }
}
