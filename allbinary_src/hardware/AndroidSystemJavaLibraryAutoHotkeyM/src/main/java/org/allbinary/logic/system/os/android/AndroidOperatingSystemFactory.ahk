; Generated Code Do Not Modify
; package org.allbinary.logic.system.os.android

class AndroidOperatingSystemFactory extends JObject {
    f_logUtil := JNull
    f_tsUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidOperatingSystemFactory")
            return
        AndroidOperatingSystemFactory.f_instance := AndroidOperatingSystemFactory().jinit_AndroidOperatingSystemFactory_0()
    }

    initFields_AndroidOperatingSystemFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
    }
    static getInstance_0() {
        return AndroidOperatingSystemFactory.f_instance
    }
    jinit_AndroidOperatingSystemFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidOperatingSystemFactory()
        return this
    }
    getOperatingSystemInstance_0() {
        try {
            l_GenericOperatingSystem := JNull
            l_systemProperties := SystemProperties.getInstance_0()
            l_osName := l_systemProperties.getName_0()
            if ((this.f_tsUtil.compareTo_2(l_osName, OperatingSystems.getInstance_0().f_ANDROID) == 0)) {
                l_GenericOperatingSystem := AndroidOS().jinit_AndroidOS_0()
            } else {
                if (OperatingSystems.getInstance_0().isUnknownSpecificOSAllowed_0()) {
                    l_GenericOperatingSystem := AndroidOS().jinit_AndroidOS_0()
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("Specific Android OS Not Supported: " . l_osName)))
                }
            }
            return l_GenericOperatingSystem
        } catch Any as jcaughtN68453e {
            jcaughtN68453 := JR.caught(jcaughtN68453e)
            if (JR.instanceOf(jcaughtN68453, "Exception")) {
                l_e := jcaughtN68453
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4("Failed to get OperatingSystem returning NoOperatingSystem", this, l_commonStrings.f_GET_INSTANCE, l_e)
            return NoOperatingSystem.f_NO_OPERATING_SYSTEM
            } else {
                throw jcaughtN68453
            }
        }
    }
}


