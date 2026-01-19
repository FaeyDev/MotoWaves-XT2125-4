ui_print " "

# check magisk manager
if [ "$BOOTMODE" != true ]; then
  abort "- Please flash via Magisk Manager only!"
fi

# information
MODVER=`grep_prop version $MODPATH/module.prop`
MODVERCODE=`grep_prop versionCode $MODPATH/module.prop`
ui_print "- id=$MODID"
ui_print "  version=$MODVER"
ui_print "  versionCode=$MODVERCODE"
ui_print " "

# check architecture
if [ "$ARCH" == arm64 ]; then
  ui_print "- Architecture $ARCH"
  ui_print " "
else
  ui_print "! Unsupported architecture $ARCH. This module is only for"
  ui_print "  arm64 architecture."
  abort
fi

# check sdk
if [ "$API" -lt 28 ]; then
  ui_print "! Unsupported SDK $API. You have to upgrade your"
  ui_print "  Android version at least Pie SDK API 28 to use this"
  ui_print "  module."
  abort
else
  ui_print "- SDK $API"
  if [ "$API" -lt 30 ]; then
    cp -rf $MODPATH/system10/* $MODPATH/system
  fi
  ui_print " "
fi

# cleaning
ui_print "- Cleaning..."
APP1=MotoWaves
APP2=WavesService
APP3=MotoSignatureApp
PKG1=com.motorola.motowaves
PKG2=com.waves.maxxservice
PKG3=com.motorola.motosignature.app
PKGCACHE=/data/system/package_cache
rm -f `find /data/dalvik-cache -type f -name *$APP1*`
rm -f `find /data/dalvik-cache -type f -name *$APP2*`
rm -f `find $PKGCACHE -type f -name $APP1*`
rm -f `find $PKGCACHE -type f -name $APP2*`
rm -f `find $PKGCACHE -type f -name $APP3*`
rm -f `find $PKGCACHE -type f -name $PKG1*`
rm -f `find $PKGCACHE -type f -name $PKG2*`
rm -f `find $PKGCACHE -type f -name $PKG3*`
rm -f $MODPATH/LICENSE
rm -rf $MODPATH/system10
ui_print " "

# extract lib
ui_print "- Extracting $APP2 lib..."
APK=$MODPATH/system/priv-app/$APP2\V2/$APP2\V2.apk
LIB=$MODPATH/system/priv-app/$APP2\V2/lib/arm
unzip -d $TMPDIR -o $APK lib/armeabi-v7a/*
cp -f $TMPDIR/lib/armeabi-v7a/* $LIB
ui_print " "

# set owner/group and se context
ui_print "- Setting owner/group and SE context..."
chown 0.2000 $MODPATH/system/vendor
chown 0.2000 $MODPATH/system/vendor/etc
chown 0.2000 $MODPATH/system/vendor/etc/audio
chown 0.2000 $MODPATH/system/vendor/lib*
chown 0.2000 $MODPATH/system/vendor/lib*/soundfx
chcon -R u:object_r:system_lib_file:s0 $MODPATH/system/lib*
chcon -R u:object_r:vendor_file:s0 $MODPATH/system/vendor
chcon -R u:object_r:vendor_configs_file:s0 $MODPATH/system/vendor/etc
ui_print " "

# check feature
#FEAT=com.motorola.software.motoaudio.motowaves
#if ! pm list features | grep -Eq $FEAT; then
#  echo 'rm -rf /data/user/*/com.android.vending' >> $MODPATH/cleaner.sh
#  ui_print "- Play Store data will be cleared automatically on"
#  ui_print "  next reboot for Moto Audio updates."
#  ui_print " "
#fi



