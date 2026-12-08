import 'dart:async';
import 'package:movies_app/common/base_view_model.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';
import 'package:movies_app/features/movies/model/user_model.dart';
import 'package:movies_app/features/movies/repository/auth_repository.dart';
import 'package:movies_app/features/movies/repository/profile_repository.dart';
import 'package:movies_app/features/movies/repository/user_movies_repository.dart';

class ProfileViewModel extends BaseViewModel {
  ProfileViewModel({
    ProfileRepository? profileRepository,
    UserMoviesRepository? moviesRepository,
    AuthRepository? authRepository,
  })  : _profileRepository = profileRepository ?? ProfileRepository(),
        _moviesRepository = moviesRepository ?? UserMoviesRepository(),
        _authRepository = authRepository ?? AuthRepository();

  final ProfileRepository _profileRepository;
  final UserMoviesRepository _moviesRepository;
  final AuthRepository _authRepository;

  StreamSubscription<List<MovieModel>>? _watchlistSub;
  StreamSubscription<List<MovieModel>>? _historySub;
  bool _closed = false;

  UserModel? _user;
  UserModel? get user => _user;

  List<MovieModel> _watchlist = const [];
  List<MovieModel> get watchlist => _watchlist;

  List<MovieModel> _history = const [];
  List<MovieModel> get history => _history;

  int _tabIndex = 0;
  int get tabIndex => _tabIndex;

  Future<void> load() async {
    await runGuarded(() async {
      _user = await _profileRepository.getCurrentUser();
    });
    if (_closed) return;

    _watchlistSub = _moviesRepository.watchlistStream().listen(
          (movies) {
        _watchlist = movies;
        notifyListeners();
      },
      onError: (_) {},
    );

    _historySub = _moviesRepository.historyStream().listen(
          (movies) {
        _history = movies;
        notifyListeners();
      },
      onError: (_) {},
    );
  }

  Future<void> reloadUser() async {
    try {
      _user = await _profileRepository.getCurrentUser();
    } catch (_) {
      return;
    }
    if (!_closed) notifyListeners();
  }

  void changeTab(int index) {
    if (_tabIndex == index) return;
    _tabIndex = index;
    notifyListeners();
  }

  Future<bool> signOut() async {
    await _watchlistSub?.cancel();
    await _historySub?.cancel();
    return runGuarded(_authRepository.signOut);
  }

  @override
  void dispose() {
    _closed = true;
    _watchlistSub?.cancel();
    _historySub?.cancel();
    super.dispose();
  }
}