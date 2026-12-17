#!/bin/sh

exec java \
  --add-opens=java.base/java.lang=ALL-UNNAMED \
  --add-opens=java.base/jdk.internal.org.objectweb.asm=ALL-UNNAMED \
  --add-opens=java.base/jdk.internal.org.objectweb.asm.tree=ALL-UNNAMED \
  -Dawt.useSystemAAFontSettings=on \
  -javaagent:/opt/burpsuite-professional/loader.jar \
  ${BURP_JVM_OPTS} \
  -jar /opt/burpsuite-professional/burpsuite_pro.jar \
  "$@"
