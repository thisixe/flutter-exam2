# Drift (for SQLite)
-keep class * extends androidx.room.RoomDatabase
-keep class * extends com.simolus3.drift.runtime.api.DriftDatabase

# Hive
-keep class com.hive_flutter.** { *; }

# Google ML Kit
-keep class com.google.mlkit.** { *; }

# Google Generative AI
-keep class com.google.ai.client.generativeai.** { *; }

# General Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.external.angle.** { *; }
-keep class io.flutter.plugins.** { *; }
