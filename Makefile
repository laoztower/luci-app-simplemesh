include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-simplemesh
PKG_VERSION:=1.0.0
PKG_RELEASE:=1
PKG_LICENSE:=MIT

LUCI_TITLE:=LuCI support for Simple Mesh Wi-Fi Roaming (802.11k/v/r)
LUCI_DEPENDS:=+luci-base
LUCI_PKGARCH:=all

define Package/luci-app-simplemesh/conffiles
/etc/config/simplemesh
endef

ifneq ($(wildcard $(TOPDIR)/feeds/luci/luci.mk),)
include $(TOPDIR)/feeds/luci/luci.mk
else
include ../../luci.mk
endif

# call BuildPackage - OpenWrt buildroot signature
