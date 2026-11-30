; Generated Code Do Not Modify
; package org.allbinary.logic.system.os.solaris

class SolarisOperatingSystemFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SolarisOperatingSystemFactory")
            return
        SolarisOperatingSystemFactory.f_instance := SolarisOperatingSystemFactory().jinit_SolarisOperatingSystemFactory_0()
    }

    initFields_SolarisOperatingSystemFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return SolarisOperatingSystemFactory.f_instance
    }
    jinit_SolarisOperatingSystemFactory_0() {
        this.jinit_JObject_0()
        this.initFields_SolarisOperatingSystemFactory()
        return this
    }
    getOperatingSystemInstance_0() {
        try {
            l_operatingSystems := OperatingSystems.getInstance_0()
            l_osName := SystemProperties.getInstance_0().getName_0()
            l_operatingSystemInterface := JNull
            if ((l_osName.compareTo_1(l_operatingSystems.f_SOLARIS) == 0)) {
                l_operatingSystemInterface := SolarisOS().jinit_SolarisOS_0()
            } else {
                if (l_operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    l_operatingSystemInterface := SolarisOS().jinit_SolarisOS_0()
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("Specific Solaris OS Not Supported: " . l_osName)))
                }
            }
            return l_operatingSystemInterface
        } catch Any as jcaughtN69069e {
            jcaughtN69069 := JR.caught(jcaughtN69069e)
            if (JR.instanceOf(jcaughtN69069, "Exception")) {
                l_e := jcaughtN69069
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return NoOperatingSystem.f_NO_OPERATING_SYSTEM
            } else {
                throw jcaughtN69069
            }
        }
    }
}


