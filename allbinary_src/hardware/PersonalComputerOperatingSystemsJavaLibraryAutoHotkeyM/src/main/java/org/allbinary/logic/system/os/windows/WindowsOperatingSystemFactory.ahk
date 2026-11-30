; Generated Code Do Not Modify
; package org.allbinary.logic.system.os.windows

class WindowsOperatingSystemFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "WindowsOperatingSystemFactory")
            return
        WindowsOperatingSystemFactory.f_instance := WindowsOperatingSystemFactory().jinit_WindowsOperatingSystemFactory_0()
    }

    initFields_WindowsOperatingSystemFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return WindowsOperatingSystemFactory.f_instance
    }
    jinit_WindowsOperatingSystemFactory_0() {
        this.jinit_JObject_0()
        this.initFields_WindowsOperatingSystemFactory()
        return this
    }
    getOperatingSystemInstance_0() {
        try {
            l_operatingSystems := OperatingSystems.getInstance_0()
            l_osName := SystemProperties.getInstance_0().getName_0()
            l_operatingSystemInterface := JNull
            if ((l_osName.compareTo_1(l_operatingSystems.f_WINDOWS_NT) == 0)) {
                l_operatingSystemInterface := WindowsOS().jinit_WindowsOS_0()
            } else if ((l_osName.compareTo_1(l_operatingSystems.f_WINDOWS_10) == 0)) {
                l_operatingSystemInterface := WindowsOS().jinit_WindowsOS_0()
            } else if ((l_osName.compareTo_1(l_operatingSystems.f_WINDOWS_11) == 0)) {
                l_operatingSystemInterface := WindowsOS().jinit_WindowsOS_0()
            } else if ((l_osName.compareTo_1(l_operatingSystems.f_WINDOWS2000) == 0)) {
                l_operatingSystemInterface := WindowsOS().jinit_WindowsOS_0()
            } else if ((l_osName.compareTo_1(l_operatingSystems.f_WINDOWS_XP) == 0)) {
                l_operatingSystemInterface := WindowsOS().jinit_WindowsOS_0()
            } else if ((l_osName.compareTo_1(l_operatingSystems.f_WINDOWS_VISTA) == 0)) {
                l_operatingSystemInterface := WindowsOS().jinit_WindowsOS_0()
            } else {
                if (l_operatingSystems.isUnknownSpecificOSAllowed_0()) {
                    l_operatingSystemInterface := WindowsOS().jinit_WindowsOS_0()
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("Specific Windows OS Not Supported: " . l_osName)))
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


