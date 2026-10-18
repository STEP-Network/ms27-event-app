# R8 rules for the Media Summit '27 app (release builds run with minify + shrink).

# Flutter / plugin registration.
-keep class io.flutter.plugins.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.embedding.** { *; }

# drift + sqlite3 (sqlite3_flutter_libs loads the native library by name).
-keep class eu.simonbinder.** { *; }
-keep class org.sqlite.** { *; }

# mobile_scanner → ML Kit barcode scanning.
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.vision.** { *; }
-keep class com.google.android.odml.** { *; }
-dontwarn com.google.mlkit.**
-dontwarn com.google.android.gms.**

# flutter_local_notifications keeps its receivers via the manifest; Gson models:
-keep class com.dexterous.** { *; }
-keepattributes *Annotation*, Signature, InnerClasses, EnclosingMethod

# Play Core split-install classes are referenced by Flutter's deferred components but not used here.
-dontwarn com.google.android.play.core.**
