/*
lib/
│
├── main.dart
│
├── core/                        # Shared utilities
│   ├── constants/               # Colors, strings, API keys
│   ├── utils/                   # Helpers (validators, formatters)
│   └── widgets/                 # Reusable UI widgets
│
├── data/                        # Data layer
│   ├── models/                  # Data models (User, Todo, etc.)
│   ├── repositories/            # Abstract + implementation repos
│   │   ├── auth_repository.dart
│   │   └── todo_repository.dart
│   └── services/                # API, Firebase, Local DB
│       ├── api_service.dart
│       └── local_storage.dart
│
├── logic/                       # Business Logic Layer
│   └── bloc/
│       ├── auth/                # Auth Feature
│       │   ├── auth_bloc.dart
│       │   ├── auth_event.dart
│       │   └── auth_state.dart
│       │
│       ├── counter/             # Counter Feature
│       │   ├── counter_bloc.dart
│       │   ├── counter_event.dart
│       │   └── counter_state.dart
│       │
│       └── todo/                # Todo Feature
│           ├── todo_bloc.dart
│           ├── todo_event.dart
│           └── todo_state.dart
│
└── presentation/                # UI Layer
├── routes/                  # App routes/navigation
│   └── app_router.dart
│
├── screens/                 # Screens by feature
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   │
│   ├── counter/
│   │   └── counter_screen.dart
│   │
│   └── todo/
│       ├── todo_screen.dart
│       └── widgets/
│           └── todo_item.dart
│
└── themes/                  # App theme, dark/light mode
└── app_theme.dart
*/
