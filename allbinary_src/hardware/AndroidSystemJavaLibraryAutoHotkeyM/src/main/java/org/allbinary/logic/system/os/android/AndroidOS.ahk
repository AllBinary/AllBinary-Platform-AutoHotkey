; Generated Code Do Not Modify
; package org.allbinary.logic.system.os.android

class AndroidOS extends GenericOperatingSystem {
    f_stringBuffer := JNull
    f_DEVICE_ID := JNull
    f_DEVICE_SOFTWARE_VERSION := JNull
    f_LINE_1_NUMBER := JNull
    f_OUYA := JNull

    initFields_AndroidOS() {
        this.f_stringBuffer := StringMaker().jinit_StringMaker_0()
        this.f_DEVICE_ID := "DeviceId"
        this.f_DEVICE_SOFTWARE_VERSION := "DeviceSoftwareVersion"
        this.f_LINE_1_NUMBER := "Line1Number"
        this.f_OUYA := "ouya"
    }
    jinit_AndroidOS_0() {
        this.jinit_GenericOperatingSystem_0()
        this.initFields_AndroidOS()
        l_SDK_VERSION := AndroidInfoFactory.getInstance_0().getVersion_0()
        if ((l_SDK_VERSION > 10)) {
            this.f_scalable := true
        }
        l_properties := AndroidSystemProperties.getInstance_0()
        l_commonStrings := CommonSeps.getInstance_0()
        this.f_stringBuffer.append_1(this.f_DEVICE_ID)
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getDeviceId_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1(this.f_DEVICE_SOFTWARE_VERSION)
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getDeviceSoftwareVersion_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1(this.f_LINE_1_NUMBER)
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getLine1Number_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("NetworkCountryIso")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getNetworkCountryIso_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("NetworkOperator")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getNetworkOperator_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("NetworkOperatorName")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getNetworkOperatorName_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("NetworkType")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.appendint_1(l_properties.getNetworkType_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("PhoneType")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.appendint_1(l_properties.getPhoneType_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("SimCountryIso")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getSimCountryIso_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("SimOperator")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getSimOperator_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("SimOperatorName")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getSimOperatorName_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("SimSerialNumber")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getSimSerialNumber_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("SubscriberId")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getSubscriberId_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("VoiceMailAlphaTag")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getVoiceMailAlphaTag_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        this.f_stringBuffer.append_1("VoiceMailNumber")
        this.f_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        this.f_stringBuffer.append_1(l_properties.getVoiceMailNumber_0())
        this.f_stringBuffer.append_1(l_commonStrings.f_SPACE)
        return this
    }
    isOverScan_0() {
        l_properties := AndroidSystemProperties.getInstance_0()
        if ((l_properties.getDevice_0().toLowerCase_0().indexOf_1(this.f_OUYA) >= 0)) {
            return true
        }
        return false
    }
    getOverScanXPercent_0() {
        return 90
    }
    getOverScanYPercent_0() {
        return 90
    }
    toString_0() {
        l_osBuffer := StringMaker().jinit_StringMaker_0()
        l_osBuffer.append_1(super.toString_0())
        l_osBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_osBuffer.append_1("Other System Info: `n")
        l_osBuffer.append_1(this.f_stringBuffer.toString_0())
        return l_osBuffer.toString_0()
    }
}


