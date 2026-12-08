import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/movies/model/movie_model.dart';

class UserMoviesRepository {
  UserMoviesRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  String get _uid => _auth.currentUser!.uid;

  CollectionReference<Map<String, dynamic>> _collection(String name) =>
      _firestore.collection('users').doc(_uid).collection(name);

  Stream<List<MovieModel>> watchlistStream() => _stream('watchlist');

  Stream<List<MovieModel>> historyStream() => _stream('history');

  Stream<List<MovieModel>> _stream(String name) {
    return _collection(name)
        .orderBy('savedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
          .map((doc) => MovieModel.fromMap(doc.data()))
          .toList(),
    );
  }

  Future<bool> isInWatchlist(int movieId) async {
    final doc = await _collection('watchlist').doc('$movieId').get();
    return doc.exists;
  }

  Future<void> addToWatchlist(MovieModel movie) => _put('watchlist', movie);

  Future<void> removeFromWatchlist(int movieId) {
    return _collection('watchlist').doc('$movieId').delete();
  }

  Future<void> addToHistory(MovieModel movie) => _put('history', movie);

  Future<void> _put(String name, MovieModel movie) {
    return _collection(name).doc('${movie.id}').set({
      ...movie.toMap(),
      'savedAt': FieldValue.serverTimestamp(),
    });
  }
}