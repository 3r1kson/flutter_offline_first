class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.example.com';
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Hive Box Names
  static const String todoBoxName = 'todos';
  static const String syncQueueBoxName = 'sync_queue';
  static const String userBoxName = 'user';

  // API Endpoints
  static const String getTodosEndpoint = '/todos';
  static const String addTodoEndpoint = '/todos';
  static const String updateTodoEndpoint = '/todos';
  static const String deleteTodoEndpoint = '/todos';

  // Error Messages
  static const String serverErrorMessage = 'Server error occurred';
  static const String networkErrorMessage = 'Network error occurred';
  static const String cacheErrorMessage = 'Cache error occurred';
  static const String unknownErrorMessage = 'Unknown error occurred';
  static const String noInternetMessage = 'No internet connection';
  static const String timeoutErrorMessage = 'Request timeout';

  // Success Messages
  static const String todoAddedSuccess = 'Todo added successfully';
  static const String todoUpdatedSuccess = 'Todo updated successfully';
  static const String todoDeletedSuccess = 'Todo deleted successfully';
  static const String syncSuccess = 'Data synced successfully';

  // Validation Messages
  static const String emptyTitleError = 'Title cannot be empty';
  static const String emptyDescriptionError = 'Description cannot be empty';
  static const String titleTooLongError = 'Title is too long';
  static const String descriptionTooLongError = 'Description is too long';

  // Validation Constraints
  static const int maxTitleLength = 100;
  static const int maxDescriptionLength = 500;
  static const int minTitleLength = 1;
  static const int minDescriptionLength = 1;

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double defaultElevation = 2.0;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 500);
  static const Duration longAnimationDuration = Duration(milliseconds: 1000);

  // Sync Configuration
  static const Duration syncInterval = Duration(minutes: 5);
  static const int maxSyncRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // Pagination
  static const int pageSize = 20;
  static const int initialPage = 1;

  // Date Format
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'MMM dd, yyyy';
  static const String displayTimeFormat = 'HH:mm';
}

class AppStrings {
  // App Title
  static const String appTitle = 'Offline First Todo';
  static const String appSubtitle = 'Stay productive, always';

  // Navigation
  static const String home = 'Home';
  static const String todos = 'Todos';
  static const String settings = 'Settings';
  static const String about = 'About';

  // Actions
  static const String add = 'Add';
  static const String edit = 'Edit';
  static const String delete = 'Delete';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String retry = 'Retry';
  static const String sync = 'Sync';
  static const String clear = 'Clear';

  // Labels
  static const String title = 'Title';
  static const String description = 'Description';
  static const String completed = 'Completed';
  static const String pending = 'Pending';
  static const String synced = 'Synced';
  static const String unsynced = 'Unsynced';
  static const String syncStatus = 'Sync Status';
  static const String createdAt = 'Created';
  static const String updatedAt = 'Updated';

  // Dialogs
  static const String addTodo = 'Add Todo';
  static const String editTodo = 'Edit Todo';
  static const String deleteTodo = 'Delete Todo';
  static const String confirmDelete = 'Are you sure you want to delete this todo?';

  // Status Messages
  static const String syncing = 'Syncing...';
  static const String syncingComplete = 'Sync complete';
  static const String syncingFailed = 'Sync failed';
  static const String offline = 'Offline';
  static const String online = 'Online';
  static const String pendingSync = 'Pending Sync';

  // Empty States
  static const String noTodos = 'No todos yet';
  static const String noTodosDescription = 'Create your first todo to get started';
  static const String noResults = 'No results found';

  // Error States
  static const String errorOccurred = 'An error occurred';
  static const String tryAgain = 'Try Again';
  static const String goHome = 'Go Home';
}

class AppDimensions {
  // Padding & Margin
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  // Button Sizes
  static const double buttonHeightSmall = 36.0;
  static const double buttonHeightMedium = 44.0;
  static const double buttonHeightLarge = 52.0;

  // Card Sizes
  static const double cardElevation = 2.0;
  static const double cardBorderRadius = 12.0;

  // List Item Height
  static const double listItemHeight = 72.0;

  // AppBar Height
  static const double appBarHeight = 56.0;

  // Bottom Sheet Height
  static const double bottomSheetHeight = 300.0;
}
