import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/kanban/data/datasources/board_local_data_source.dart';
import '../../features/kanban/data/repositories/local_board_repository_impl.dart';
import '../../features/kanban/domain/repositories/board_repository.dart';
import '../../features/kanban/domain/usecases/add_card_to_list.dart';
import '../../features/kanban/domain/usecases/add_list_to_board.dart';
import '../../features/kanban/domain/usecases/create_board.dart';
import '../../features/kanban/domain/usecases/delete_board.dart';
import '../../features/kanban/domain/usecases/delete_card.dart';
import '../../features/kanban/domain/usecases/delete_list.dart';
import '../../features/kanban/domain/usecases/get_board_by_id.dart';
import '../../features/kanban/domain/usecases/get_boards.dart';
import '../../features/kanban/domain/usecases/get_card_by_id.dart';
import '../../features/kanban/domain/usecases/move_card.dart';
import '../../features/kanban/domain/usecases/reorder_lists.dart';
import '../../features/kanban/domain/usecases/reorder_cards.dart';
import '../../features/kanban/domain/usecases/update_board.dart';
import '../../features/kanban/domain/usecases/update_card.dart';
import '../../features/kanban/domain/usecases/update_list.dart';
import '../../features/kanban/presentation/cubit/board_cubit.dart';
import '../../features/kanban/presentation/cubit/boards_cubit.dart';
import '../../features/kanban/presentation/cubit/card_details_cubit.dart';

final GetIt serviceLocator = GetIt.instance;

Future<void> setupServiceLocator() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  serviceLocator
    ..registerLazySingleton<BoardLocalDataSource>(
      () => BoardLocalDataSourceImpl(sharedPreferences: sharedPreferences),
    )
    ..registerLazySingleton<BoardRepository>(
      () => LocalBoardRepositoryImpl(localDataSource: serviceLocator<BoardLocalDataSource>()),
    )
    ..registerLazySingleton<GetBoards>(
      () => GetBoards(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<GetBoardById>(
      () => GetBoardById(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<GetCardById>(
      () => GetCardById(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<CreateBoard>(
      () => CreateBoard(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<UpdateBoard>(
      () => UpdateBoard(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<DeleteBoard>(
      () => DeleteBoard(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<AddListToBoard>(
      () => AddListToBoard(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<UpdateList>(
      () => UpdateList(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<DeleteList>(
      () => DeleteList(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<AddCardToList>(
      () => AddCardToList(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<UpdateCard>(
      () => UpdateCard(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<DeleteCard>(
      () => DeleteCard(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<MoveCard>(() => MoveCard(repository: serviceLocator<BoardRepository>()))
    ..registerLazySingleton<ReorderLists>(
      () => ReorderLists(repository: serviceLocator<BoardRepository>()),
    )
    ..registerLazySingleton<ReorderCards>(
      () => ReorderCards(repository: serviceLocator<BoardRepository>()),
    )
    ..registerFactory(
      () => BoardsCubit(
        getBoards: serviceLocator<GetBoards>(),
        createBoard: serviceLocator<CreateBoard>(),
        updateBoard: serviceLocator<UpdateBoard>(),
        deleteBoard: serviceLocator<DeleteBoard>(),
      ),
    )
    ..registerFactory(
      () => BoardCubit(
        getBoardById: serviceLocator<GetBoardById>(),
        addListToBoard: serviceLocator<AddListToBoard>(),
        updateList: serviceLocator<UpdateList>(),
        deleteList: serviceLocator<DeleteList>(),
        addCardToList: serviceLocator<AddCardToList>(),
        updateCard: serviceLocator<UpdateCard>(),
        deleteCard: serviceLocator<DeleteCard>(),
        moveCard: serviceLocator<MoveCard>(),
        reorderLists: serviceLocator<ReorderLists>(),
        reorderCards: serviceLocator<ReorderCards>(),
        updateBoard: serviceLocator<UpdateBoard>(),
      ),
    )
    ..registerFactory(
      () => CardDetailsCubit(
        getCardById: serviceLocator<GetCardById>(),
        updateCard: serviceLocator<UpdateCard>(),
      ),
    );
}
