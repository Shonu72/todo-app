import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../theme_repository.dart';

// Events
abstract class ThemeEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class ChangeTheme extends ThemeEvent {
  final SanctuaryTheme theme;
  ChangeTheme(this.theme);

  @override
  List<Object> get props => [theme];
}

// State
class ThemeState extends Equatable {
  final SanctuaryTheme theme;
  const ThemeState(this.theme);

  @override
  List<Object> get props => [theme];
}

// Bloc
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemeRepository _repository;

  ThemeBloc(this._repository) : super(ThemeState(_repository.theme)) {
    on<ChangeTheme>((event, emit) async {
      await _repository.setTheme(event.theme);
      emit(ThemeState(event.theme));
    });
  }
}
