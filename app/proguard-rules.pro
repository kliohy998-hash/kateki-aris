# No custom keep rules are currently required; R8's default Android/Kotlin/Compose rules suffice.

# Aris: optional Guava/J2ObjC annotation class absent on Android; R8 read it as missing.
-dontwarn com.google.j2objc.annotations.ReflectionSupport
