; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class SystemProperties extends JObject {
    f_OS_NAME := JNull
    f_OS_ARCH := JNull
    f_OS_VERSION := JNull
    f_USER_HOME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SystemProperties")
            return
        SystemProperties.f_instance := SystemProperties().jinit_SystemProperties_0()
    }

    initFields_SystemProperties() {
        this.f_OS_NAME := "os.name"
        this.f_OS_ARCH := "os.arch"
        this.f_OS_VERSION := "os.version"
        this.f_USER_HOME := "user.home"
    }
    static getInstance_0() {
        return SystemProperties.f_instance
    }
    jinit_SystemProperties_0() {
        this.jinit_JObject_0()
        this.initFields_SystemProperties()
        return this
    }
    getName_0() {
        return System.getProperty_1(this.f_OS_NAME)
    }
    getArch_0() {
        return System.getProperty_1(this.f_OS_ARCH)
    }
    getVersion_0() {
        return System.getProperty_1(this.f_OS_VERSION)
    }
    getUserHomePath_0() {
        return System.getProperty_1(this.f_USER_HOME)
    }
}


