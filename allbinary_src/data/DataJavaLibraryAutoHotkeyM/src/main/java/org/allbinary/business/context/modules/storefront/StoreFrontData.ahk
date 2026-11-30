; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront

class StoreFrontData extends JObject {
    f_CANCEL := JNull
    f_SELECT := JNull
    f_INSTALL := JNull
    f_INSTALL_COMPLETE := JNull
    f_NAME := JNull
    f_CURRENTHOSTNAME := JNull
    f_CURRENTHOSTNAMEPATH := JNull
    f_CURRENTHOMEHOSTNAME := JNull
    f_CURRENTHOMEHOSTNAMEPATH := JNull
    f_HOMEHOSTNAME := JNull
    f_HOMEHOSTNAMEPATH := JNull
    f_HOSTNAME := JNull
    f_HOSTNAMEPATH := JNull
    f_TESTHOMEHOSTNAME := JNull
    f_TESTHOMEHOSTNAMEPATH := JNull
    f_TESTHOSTNAME := JNull
    f_TESTHOSTNAMEPATH := JNull
    f_IMAGEPATH := JNull
    f_STATICPATH := JNull
    f_CATEGORYPATH := JNull
    f_INVENTORYCONTROL := JNull
    f_CONFIGURATION := JNull
    f_SUBSTORES := JNull
    f_TAGLOCATION := JNull
    f_PACKAGELOCATION := JNull
    f_FTP := JNull
    f_FTPPATH := JNull
    f_FTPUSERNAME := JNull
    f_FTPPASSWORD := JNull
    f_TESTFTP := JNull
    f_TESTFTPPATH := JNull
    f_TESTFTPUSERNAME := JNull
    f_TESTFTPPASSWORD := JNull
    f_SELECTSTORENAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StoreFrontData")
            return
        StoreFrontData.f_instance := StoreFrontData().jinit_StoreFrontData_0()
    }

    initFields_StoreFrontData() {
        this.f_CANCEL := "Cancel Store Front"
        this.f_SELECT := "Select Store Front"
        this.f_INSTALL := "Install Store Front"
        this.f_INSTALL_COMPLETE := "Install Store Front Complete"
        this.f_NAME := "STOREFRONT_NAME"
        this.f_CURRENTHOSTNAME := "STOREFRONT_CURRENTHOSTNAME"
        this.f_CURRENTHOSTNAMEPATH := "STOREFRONT_CURRENTHOSTNAMEPATH"
        this.f_CURRENTHOMEHOSTNAME := "STOREFRONT_CURRENTHOMEHOSTNAME"
        this.f_CURRENTHOMEHOSTNAMEPATH := "STOREFRONT_CURRENTHOMEHOSTNAMEPATH"
        this.f_HOMEHOSTNAME := "STOREFRONT_HOMEHOSTNAME"
        this.f_HOMEHOSTNAMEPATH := "STOREFRONT_HOMEHOSTNAMEPATH"
        this.f_HOSTNAME := "STOREFRONT_HOSTNAME"
        this.f_HOSTNAMEPATH := "STOREFRONT_HOSTNAMEPATH"
        this.f_TESTHOMEHOSTNAME := "STOREFRONT_TESTHOMEHOSTNAME"
        this.f_TESTHOMEHOSTNAMEPATH := "STOREFRONT_TESTHOMEHOSTNAMEPATH"
        this.f_TESTHOSTNAME := "STOREFRONT_TESTHOSTNAME"
        this.f_TESTHOSTNAMEPATH := "STOREFRONT_TESTHOSTNAMEPATH"
        this.f_IMAGEPATH := "STOREFRONT_IMAGEPATH"
        this.f_STATICPATH := "STOREFRONT_STATICPATH"
        this.f_CATEGORYPATH := "STOREFRONT_CATEGORYPATH"
        this.f_INVENTORYCONTROL := "STOREFRONT_INVENTORYCONTROL"
        this.f_CONFIGURATION := "STOREFRONT_CONFIGURATION"
        this.f_SUBSTORES := "STOREFRONT_SUBSTORES"
        this.f_TAGLOCATION := "STOREFRONT_TAGLOCATION"
        this.f_PACKAGELOCATION := "STOREFRONT_PACKAGELOCATION"
        this.f_FTP := "STOREFRONT_FTP"
        this.f_FTPPATH := "STOREFRONT_FTPPATH"
        this.f_FTPUSERNAME := "STOREFRONT_FTPUSERNAME"
        this.f_FTPPASSWORD := "STOREFRONT_FTPPASSWORD"
        this.f_TESTFTP := "STOREFRONT_TESTFTP"
        this.f_TESTFTPPATH := "STOREFRONT_TESTFTPPATH"
        this.f_TESTFTPUSERNAME := "STOREFRONT_TESTFTPUSERNAME"
        this.f_TESTFTPPASSWORD := "STOREFRONT_TESTFTPPASSWORD"
        this.f_SELECTSTORENAME := "STOREFRONT_SELECTSTORENAME"
    }

    jinit_StoreFrontData_0() {
        this.jinit_JObject_0()
        this.initFields_StoreFrontData()
        return this
    }
    static getInstance_0() {
        return StoreFrontData.f_instance
    }
}


