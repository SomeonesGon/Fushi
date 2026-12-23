# VLC native library
-keep class org.videolan.libvlc.** { *; }

# Flutter engine & embedding
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Fushi native channels & providers.
# This package filter MUST track applicationId / namespace in android/app/build.gradle.
# The W8 directory rename moved applicationId from app.hibiki.reader to app.fushi.reader
# but left this keep rule pointing at the old package, so it matched zero classes and
# every app-side Kotlin/Java class entered R8's optimization surface for the first time.
# R8 then horizontally merged the anonymous FullTypeReference subclasses that Injekt's
# reified `addSingleton` / `addSingletonFactory` inline into MihonChannelHandler, which
# made getGenericSuperclass() stop being a ParameterizedType and crashed
# MainActivity.onCreate with "TypeReference constructed without actual type information".
-keep class app.fushi.reader.** { *; }

# audio_service background isolate
-keep class com.ryanheise.audioservice.** { *; }

# InAppWebView
-keep class com.pichillilorenzo.flutter_inappwebview_android.** { *; }

# Drift / SQLite (moor_ffi)
-keep class com.tekartik.sqflite.** { *; }

# Kotlin metadata for reflection-based plugins
-keepattributes *Annotation*
-keep class kotlin.Metadata { *; }

# Keep native method signatures for JNI / FFI
-keepclasseswithmembernames class * {
    native <methods>;
}

# Play Core split install (referenced by Flutter engine but not bundled)
-dontwarn com.google.android.play.core.splitcompat.**
-dontwarn com.google.android.play.core.splitinstall.**
-dontwarn com.google.android.play.core.tasks.**
# ONNX Runtime (manga OCR local inference, BUG-1780).
# libonnxruntime4j_jni.so resolves these classes by NAME via JNI FindClass, so letting
# R8 rename them makes every build-session / build-tensor / throw path fail at runtime.
# This is release-only and invisible in debug (minifyEnabled is false there) -- the same
# shape as the Mihon kotlin.Lazy breakage.
# Verified against onnxruntime-android 1.23.0 and 1.28.0 (same 12 descriptors): the AAR
# ships classes.jar ONLY, with no
# consumer proguard.txt, so nothing keeps these unless we do. Descriptors hardcoded in
# the .so: MapInfo NodeInfo OnnxMap OnnxModelMetadata OnnxSequence OnnxSparseTensor
# OnnxTensor OnnxValue OrtException SequenceInfo TensorInfo ValueInfo.
# AGP's default -keepclasseswithmembernames,includedescriptorclasses only covers classes
# that declare native methods or appear in their descriptors; TensorInfo, OrtException,
# MapInfo, SequenceInfo and ValueInfo fall outside it -- a throws clause is not part of a
# method descriptor, so OrtException is unreachable that way.
-keep class ai.onnxruntime.** { *; }
