# Flutter-specific rules.
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# --- Firebase and Google Play Services Rules (Comprehensive) ---
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**
-dontwarn com.google.firebase.**

# Keep setters in data classes for Firestore
-keepclassmembers class ** {
    @com.google.firebase.firestore.PropertyName <fields>;
}

# Keep custom model classes used with Firestore
# (Update this if your package name is different)
-keepnames class com.example.ecommerce_app.models.** { *; }

# --- Google Play Core Library Rules (Fix for the R8 Missing Classes error) ---
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**

# --- Coroutines (Used by many Google libraries) ---
-keepnames class kotlinx.coroutines.internal.MainDispatcherFactory { *; }
-keepnames class kotlinx.coroutines.android.AndroidDispatcherFactory { *; }

