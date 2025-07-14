enum Routes {
  home('/home', 'home'),
  detail('/detail', 'detail');

  final String path;
  final String name;

  const Routes(this.path, this.name);
}