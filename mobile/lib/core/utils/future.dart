Future<void> runAfterBuild(void Function() callback) async {
  Future.microtask(() => callback.call());
}
