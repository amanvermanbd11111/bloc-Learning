
import '../../data/repositories/counter_repository.dart';

class ResetCounter {
  final CounterRepository repository;
  ResetCounter(this.repository);

  int call() {
    return repository.reset();
  }
}
