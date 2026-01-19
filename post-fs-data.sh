MODDIR=${0%/*}
MODID=MotoWaves

# aml
if [ -d /data/adb/modules/aml ]; then
  AML=/data/adb/aml/$MODID/system
  if [ ! -d $AML/etc ]; then
    mkdir -p $AML/etc
  fi
  if [ ! -d $AML/vendor/etc ]; then
    mkdir -p $AML/vendor/etc
  fi
fi

# store
if [ -d /sbin/.magisk ]; then
  MAGISKTMP=/sbin/.magisk
else
  MAGISKTMP=`find /dev -mindepth 2 -maxdepth 2 -type d -name .magisk`
fi
ETC=$MAGISKTMP/mirror/system/etc
VETC=$MAGISKTMP/mirror/vendor/etc
METC=$MODDIR/system/etc
MVETC=$MODDIR/system/vendor/etc
LIBPATH="\/vendor\/lib\/soundfx"
NAME=maxxaudio3
LIB=libmaxxeffect-cembedded.so
UUID=ae12da60-99ac-11df-b456-0002a5d5c51b

# acdb
ACDB=/data/adb/modules/acdb
rm -f `find $MODDIR/system -type f -name *audio*effects*`
if [ ! -d $ACDB ] || [ -f $ACDB/disable ]; then

  # destinations
  AEC=`find $ETC -type f -name *audio*effects*.conf`
  VAEC=`find $VETC -type f -name *audio*effects*.conf`
  AEX=`find $ETC -type f -name *audio*effects*.xml`
  VAEX=`find $VETC -type f -name *audio*effects*.xml`
  cp -f $AEC $METC
  cp -f $VAEC $MVETC
  cp -f $AEX $METC
  cp -f $VAEX $MVETC
  MAEC=`find $MODDIR/system -type f -name *audio*effects*.conf`
  MAEX=`find $MODDIR/system -type f -name *audio*effects*.xml`

  # patch audio effects conf
  if echo $MAEC | grep -Eq conf; then
    sed -i "/^libraries {/a\  $NAME {\n    path $LIBPATH\/$LIB\n  }" $MAEC
    sed -i "/^effects {/a\  $NAME {\n    library $NAME\n    uuid $UUID\n  }" $MAEC
    sed -i "/^        ring_helper {/ {;N s/        ring_helper {\n        }/\n/}" $MAEC
    sed -i "/^        alarm_helper {/ {;N s/        alarm_helper {\n        }/\n/}" $MAEC
    sed -i "/^        music_helper {/ {;N s/        music_helper {\n        }/\n/}" $MAEC
    sed -i "/^        voice_helper {/ {;N s/        voice_helper {\n        }/\n/}" $MAEC
    sed -i "/^        notification_helper {/ {;N s/        notification_helper {\n        }/\n/}" $MAEC
    sed -i "/^        music_post_proc {/ {;N s/        music_post_proc {\n        }/\n/}" $MAEC
    sed -i "/^        voice_post_proc {/ {;N s/        voice_post_proc {\n        }/\n/}" $MAEC
    sed -i "/^        notification_post_proc {/ {;N s/        notification_post_proc {\n        }/\n/}" $MAEC
    sed -i "/^        sa3d {/ {;N s/        sa3d {\n        }/\n/}" $MAEC
    sed -i "/^        fens {/ {;N s/        fens {\n        }/\n/}" $MAEC
    sed -i "/^        lmfv {/ {;N s/        lmfv {\n        }/\n/}" $MAEC
  fi

  # patch audio effects xml
  if echo $MAEX | grep -Eq xml; then
    sed -i "/<libraries>/a\        <library name=\"$NAME\" path=\"$LIB\"\/>" $MAEX
    sed -i "/<effects>/a\        <effect name=\"$NAME\" library=\"$NAME\" uuid=\"$UUID\"\/>" $MAEX
    sed -i 's/<apply effect="ring_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="alarm_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="music_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="voice_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="notification_helper"\/>//g' $MAEX
    sed -i 's/<apply effect="music_post_proc"\/>//g' $MAEX
    sed -i 's/<apply effect="voice_post_proc"\/>//g' $MAEX
    sed -i 's/<apply effect="notification_post_proc"\/>//g' $MAEX
    sed -i 's/<apply effect="sa3d"\/>//g' $MAEX
    sed -i 's/<apply effect="fens"\/>//g' $MAEX
    sed -i 's/<apply effect="lmfv"\/>//g' $MAEX
  fi

fi

# adspd
PUBLIC=$VETC/public.libraries.txt
MPUBLIC=$MVETC/public.libraries.txt
rm -f $MPUBLIC
cp -f $PUBLIC $MVETC
echo 'libadspd.so' >> $MPUBLIC

# patch audio policy
FILE="*policy*.conf
*policy*.xml"
PART=AUDIO_OUTPUT_FLAG_NONE
rm -f `find $MODDIR/system -type f -name *policy*`
for FILES in $FILE; do
  SAP=`find $ETC -maxdepth 1 -type f -name $FILES`
  VAP=`find $VETC -maxdepth 1 -type f -name $FILES`
  SAP2=`find $ETC/audio -type f -name $FILES`
  VAP2=`find $VETC/audio -type f -name $FILES`
  cp -f $SAP $METC
  cp -f $VAP $MVETC
  cp -f $SAP2 $METC/audio
  cp -f $VAP2 $MVETC/audio
  MAP=`find $MODDIR/system -type f -name $FILES`
  if echo $MAP | grep -Eq conf || echo $MAP | grep -Eq xml; then
    sed -i "s/AUDIO_OUTPUT_FLAG_RAW/$PART/g" $MAP
    sed -i "s/,raw//g" $MAP
  fi
done

# fix
MODULES=/data/adb/modules
PKG=com.motorola.gamemode
PKGDATA=/data/data/$PKG
FEAT=`find $MODULES -type f -name $PKG.xml`
if echo $FEAT | grep -Eq $PKG.xml && [ ! -d $PKGDATA ]; then
  mv -f $FEAT $MODULES
fi

# cleaning
if [ -f $MODDIR/cleaner.sh ]; then
  sh $MODDIR/cleaner.sh
  rm -f $MODDIR/cleaner.sh
fi

