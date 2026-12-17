# Applied automatically to the host app's R8/ProGuard run (consumerProguardFiles in build.gradle).

# Keep file names and line numbers in stack traces, so Play Console (and retrace, with the mapping.txt
# that ships in the AAB) shows Class.method(File.kt:123) for the plugin's frames. R8 rules are app-wide:
# this applies to the host's own code too. (-renamesourcefileattribute is not allowed in a consumer file;
# a host that wants file names hidden adds it to its own proguard-rules.pro.)
-keepattributes SourceFile,LineNumberTable

# ML Kit finds its components by reflection: it instantiates each ComponentRegistrar listed in the
# manifest through its no-arg constructor. R8 would strip those.
-keep class * implements com.google.firebase.components.ComponentRegistrar { <init>(); }
