import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'core/network/dio_client.dart';
import 'features/trash_classification/data/datasources/trash_remote_datasource.dart';
import 'features/trash_classification/data/repositories/trash_repository_impl.dart';
import 'features/trash_classification/domain/repositories/trash_repository.dart';
import 'features/trash_classification/domain/usecases/get_upload_url.dart';
import 'features/trash_classification/domain/usecases/upload_image.dart';
import 'features/trash_classification/domain/usecases/classify_trash.dart';
import 'features/trash_classification/presentation/cubit/classification_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Cubit
  sl.registerFactory(
    () => ClassificationCubit(
      getUploadUrl: sl(),
      uploadImage: sl(),
      classifyTrash: sl(),
    ),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetUploadUrl(sl()));
  sl.registerLazySingleton(() => UploadImage(sl()));
  sl.registerLazySingleton(() => ClassifyTrash(sl()));

  // Repository
  sl.registerLazySingleton<TrashRepository>(
    () => TrashRepositoryImpl(remoteDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<TrashRemoteDataSource>(
    () => TrashRemoteDataSourceImpl(dioClient: sl()),
  );

  // Core
  sl.registerLazySingleton(() => DioClient());
  sl.registerLazySingleton(() => Dio());
}
