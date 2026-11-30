; Generated Code Do Not Modify
; package org.allbinary.logic.system.os

class GenericOperatingSystem extends JObject {
    static jinterfaces := " OperatingSystemInterface "
    f_osName := JNull
    f_osArch := JNull
    f_osVersion := JNull
    f_characterSet := JNull
    f_scalable := false

    initFields_GenericOperatingSystem() {
        this.f_characterSet := CharacterSet().jinit_CharacterSet_0()
        this.f_scalable := false
    }
    jinit_GenericOperatingSystem_0() {
        this.jinit_JObject_0()
        this.initFields_GenericOperatingSystem()
        l_systemProperties := SystemProperties.getInstance_0()
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        if (l_stringValidationUtil.isEmpty_1(l_systemProperties.getName_0())) {
            this.f_osName := l_EMPTY_STRING
        } else {
            this.f_osName := l_systemProperties.getName_0()
        }
        if (l_stringValidationUtil.isEmpty_1(l_systemProperties.getArch_0())) {
            this.f_osArch := l_EMPTY_STRING
        } else {
            this.f_osArch := l_systemProperties.getArch_0()
        }
        if (l_stringValidationUtil.isEmpty_1(l_systemProperties.getVersion_0())) {
            this.f_osVersion := l_EMPTY_STRING
        } else {
            this.f_osVersion := l_systemProperties.getVersion_0()
        }
        return this
    }
    getName_0() {
        return this.f_osName
    }
    getVersion_0() {
        return this.f_osVersion
    }
    getArch_0() {
        return this.f_osArch
    }
    getCharacterSet_0() {
        return this.f_characterSet
    }
    isOverScan_0() {
        return false
    }
    getOverScanXPercent_0() {
        return 100
    }
    getOverScanYPercent_0() {
        return 100
    }
    isScalable_0() {
        return this.f_scalable
    }
    isAutoHide_0() {
        return false
    }
    toString_0() {
        l_NEW_LINE := CommonSeps.getInstance_0().f_NEW_LINE
        l_osBuffer := StringMaker().jinit_StringMaker_0()
        l_osBuffer.append_1("Operating System Info: `n")
        l_osBuffer.append_1(this.getName_0())
        l_osBuffer.append_1(l_NEW_LINE)
        l_osBuffer.append_1(this.getArch_0())
        l_osBuffer.append_1(l_NEW_LINE)
        l_osBuffer.append_1(this.getVersion_0())
        l_osBuffer.append_1(l_NEW_LINE)
        l_osBuffer.append_1(StringUtil.getInstance_0().toString_1(this.getCharacterSet_0()))
        l_osBuffer.append_1(l_NEW_LINE)
        return l_osBuffer.toString_0()
    }
}


