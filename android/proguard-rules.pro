# Consumer R8 rules, applied to the host app's release build.
#
# ML Kit (text recognition, document scanner) finds its components by instantiating each registrar
# reflectively through the no-argument constructor. Capacitor 9 builds with R8 strict full mode, where a
# plain `-keep class` no longer keeps constructors, so without this the registrars lose `<init>()`,
# ML Kit initialises with no components and the first document-scanner call throws a NullPointerException.
-keep class * implements com.google.firebase.components.ComponentRegistrar {
    <init>();
}
