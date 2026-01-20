MINAPI=29
MAXAPI=34
# DYNLIB=true
# DEBUG=true

pre_install() { :; }
post_install() { :; }

set_permissions() {
  set_perm_recursive $MODPATH/system/vendor/etc 0 0 0755 0755
}

##########################################################################################
# MMT Extended Logic - Don't modify anything after this
##########################################################################################

SKIPUNZIP=1
unzip -qjo "$ZIPFILE" 'common/functions.sh' -d $TMPDIR >&2
. $TMPDIR/functions.sh
