MODDIR=${0%/*}

# destinations
MAEC=`find $MODDIR/system -type f -name *audio*effects*.conf`
MAEX=`find $MODDIR/system -type f -name *audio*effects*.xml`

# store
NAME=maxxaudio3
LIBPATH="\/vendor\/lib\/soundfx"
LIB=libmaxxeffect-cembedded.so
UUID=ae12da60-99ac-11df-b456-0002a5d5c51b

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

# patch audio policy
PART=AUDIO_OUTPUT_FLAG_NONE
MAP=`find $MODDIR/system -type f -name *policy*`
if echo $MAP | grep -Eq conf || echo $MAP | grep -Eq xml; then
  sed -i "s/AUDIO_OUTPUT_FLAG_RAW/$PART/g" $MAP
  sed -i "s/,raw//g" $MAP
fi



