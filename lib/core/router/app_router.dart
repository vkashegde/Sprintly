import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/kanban/presentation/cubit/board_cubit.dart';
import '../../features/kanban/presentation/cubit/boards_cubit.dart';
import '../../features/kanban/presentation/cubit/card_details_cubit.dart';
import '../../features/kanban/presentation/pages/board_page.dart';
import '../../features/kanban/presentation/pages/boards_page.dart';
import '../../features/kanban/presentation/pages/card_details_page.dart';
import '../di/service_locator.dart';

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (context, state) => BlocProvider(
        create: (_) => serviceLocator<BoardsCubit>()..loadBoards(),
        child: const BoardsPage(),
      ),
    ),
    GoRoute(
      path: '/board/:id',
      builder: (context, state) {
        final boardId = state.pathParameters['id'] ?? '';
        return BlocProvider(
          create: (_) => serviceLocator<BoardCubit>()..loadBoard(boardId),
          child: BoardPage(boardId: boardId),
        );
      },
    ),
    GoRoute(
      path: '/card/:id',
      builder: (context, state) {
        final cardId = state.pathParameters['id'] ?? '';
        return BlocProvider(
          create: (_) => serviceLocator<CardDetailsCubit>()..loadCard(cardId),
          child: CardDetailsPage(cardId: cardId),
        );
      },
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text(state.error?.toString() ?? 'Unknown navigation error'))),
);
