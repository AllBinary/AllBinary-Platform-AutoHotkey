; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class OperatingSystemFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_genericOperatingSystem := JNull
    f_hasDetected := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OperatingSystemFactory")
            return
        OperatingSystemFactory.f_instance := OperatingSystemFactory().jinit_OperatingSystemFactory_0()
    }

    initFields_OperatingSystemFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_genericOperatingSystem := NoOperatingSystem.f_NO_OPERATING_SYSTEM
        this.f_hasDetected := false
    }
    static getInstance_0() {
        return OperatingSystemFactory.f_instance
    }
    jinit_OperatingSystemFactory_0() {
        this.jinit_JObject_0()
        this.initFields_OperatingSystemFactory()
        return this
    }
    getOperatingSystemInstance_0() {
        try {
            l_operatingSystems := OperatingSystems.getInstance_0()
            l_systemProperties := SystemProperties.getInstance_0()
            l_osName := l_systemProperties.getName_0()
            l_osArch := l_systemProperties.getArch_0()
            l_osVersion := l_systemProperties.getVersion_0()
            if ((!this.f_hasDetected)) {
                this.f_logUtil.putF_3(("osName: " . l_osName), this, this.f_commonStrings.f_GET_INSTANCE)
                this.f_hasDetected := true
                if ((l_osName.indexOf_1(l_operatingSystems.f_LINUX) >= 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                        this.f_logUtil.putF_3("Found a Linux OS", this, this.f_commonStrings.f_GET_INSTANCE)
                    }
                    this.f_genericOperatingSystem := LinuxOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                } else if ((l_osName.indexOf_1(l_operatingSystems.f_WINDOWS) >= 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                        this.f_logUtil.putF_3("Found a Windows OS", this, this.f_commonStrings.f_GET_INSTANCE)
                    }
                    this.f_genericOperatingSystem := WindowsOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                } else if ((l_osName.indexOf_1(l_operatingSystems.f_SOLARIS) >= 0)) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                        this.f_logUtil.putF_3("Found a Solaris OS", this, this.f_commonStrings.f_GET_INSTANCE)
                    }
                    this.f_genericOperatingSystem := SolarisOperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("OS Not Supported: ").append_1(l_osName).toString_0()))
                }
                l_log := LogFactory.getInstanceF_3(StringMaker().jinit_StringMaker_0().append_1("OperatingSystem Info: ").append_1(StringUtil.getInstance_0().toString_1(this.f_genericOperatingSystem)).toString_0(), this, this.f_commonStrings.f_GET_INSTANCE)
                System.f_out.println_1(l_log.toString_0())
                this.f_logUtil.putL_1(l_log)
            }
            return this.f_genericOperatingSystem
        } catch Any as jcaughtN69968e {
            jcaughtN69968 := JR.caught(jcaughtN69968e)
            if (JR.instanceOf(jcaughtN69968, "Exception")) {
                l_e := jcaughtN69968
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return NoOperatingSystem.f_NO_OPERATING_SYSTEM
            } else {
                throw jcaughtN69968
            }
        }
    }
}


