import 'package:flutter/material.dart';

import '../viewmodel/detail_viewmodel.dart';

class DetailScreen extends StatefulWidget {
  final DetailViewModel detailViewModel;

  const DetailScreen({required this.detailViewModel, super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Detail')));
  }
}
