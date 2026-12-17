// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:gerenciamento_estado_unico/contracts/observable_state.dart';
import 'package:gerenciamento_estado_unico/controllers/change_state.dart';

class StateObservable<T> extends ChangeState implements ObservableState {
  T _state;

  @override
  T get state => _state;

  set state(T newState) {
    if (newState == _state) return;
    _state = newState;
    notifyCallback();
  }

  StateObservable(this._state);
}
