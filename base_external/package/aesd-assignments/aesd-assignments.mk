##############################################################
#
# AESD-ASSIGNMENTS
#
##############################################################

AESD_ASSIGNMENTS_VERSION = '66c200f6eba809abca9dc78cb0cfa8eac082eea2'
AESD_ASSIGNMENTS_SITE = 'https://github.com/juanbarragancu/final-project-code-juanbarragancu.git'
AESD_ASSIGNMENTS_SITE_METHOD = git
AESD_ASSIGNMENTS_GIT_SUBMODULES = YES
#adding AESD_ASSIGNMENTS_MODULE_SUBDIRS for our aesd-2c module
AESD_ASSIGNMENTS_MODULE_SUBDIRS = aesd-i2c-driver

define AESD_ASSIGNMENTS_BUILD_CMDS
	$(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D)/src
endef

define AESD_ASSIGNMENTS_INSTALL_TARGET_CMDS
	$(INSTALL) -d 0755 $(@D)/src/ $(TARGET_DIR)/usr/bin/final_project/
	$(INSTALL) -m 0755 $(@D)/src/server $(TARGET_DIR)/usr/bin/final_project/server
	$(INSTALL) -m 0755 $(@D)/src/logapp $(TARGET_DIR)/usr/bin/final_project/logapp
	$(INSTALL) -m 0755 $(@D)/src/output.sh $(TARGET_DIR)/usr/bin/final_project/
	$(INSTALL) -m 0755 $(@D)/src/start_both_programs.sh $(TARGET_DIR)/usr/bin/final_project/
	$(INSTALL) -m 0755 $(@D)/src/bme_daemon.sh $(TARGET_DIR)/etc/init.d/S99bme_logger_daemon
endef

$(eval $(kernel-module))
$(eval $(generic-package))
