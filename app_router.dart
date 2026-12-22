import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart' show Key;

import '../models/note.dart';
import '../pages/note_detail_page.dart';
import '../pages/notes_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: NotesRoute.page, initial: true),
    AutoRoute(page: NoteDetailRoute.page),
  ];
}
