################################################################################
#
# custom-uname
#
################################################################################

CUSTOM_UNAME_VERSION = 1.0
CUSTOM_UNAME_SITE = ./package/custom-uname/src
CUSTOM_UNAME_SITE_METHOD = local

define CUSTOM_UNAME_BUILD_CMDS
    $(MAKE) CC="$(TARGET_CC)" LD="$(TARGET_LD)" -C $(@D)
endef

define CUSTOM_UNAME_INSTALL_TARGET_CMDS
    $(INSTALL) -D -m 0755 $(@D)/custom-uname $(TARGET_DIR)/usr/bin
endef

$(eval $(generic-package))
