# Release builds run R8 (full mode, the default since AGP 8) with resource
# shrinking: Flutter's Gradle plugin turns both on for every release build
# and adds this file to Android's optimize rules and Flutter's own. Keep
# only what is reached by name from native code or reflection.

# hev-socks5-tunnel binds its native methods to this class by name.
-keep class com.arman.firefoxvpn.Tun2Socks { *; }

# The Go core (gomobile bind): Go calls back into these classes through
# JNI by name. gomobile's aar carries the same rules; kept here too so a
# different gomobile version cannot leave the core without them.
-keep class go.** { *; }
-keep class mobile.** { *; }
-dontwarn go.**
-dontwarn mobile.**
