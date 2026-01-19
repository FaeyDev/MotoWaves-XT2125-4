MODID=MotoWaves
rm -rf /mnt/vendor/metadata/magisk/$MODID
rm -rf /mnt/vendor/persist/magisk/$MODID
rm -rf /data/unencrypted/magisk/$MODID
rm -rf /cache/magisk/$MODID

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



