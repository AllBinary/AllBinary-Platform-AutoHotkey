; Generated Code Do Not Modify
; package org.allbinary.logic.system.os.android

class AndroidSystemProperties extends JObject {
    f_commonStrings := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidSystemProperties")
            return
        AndroidSystemProperties.f_SINGLETON := AndroidSystemProperties().jinit_AndroidSystemProperties_1(ResourceUtil.getInstance_0().getContext_0())
    }

    initFields_AndroidSystemProperties() {
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    static getInstance_0() {
        return AndroidSystemProperties.f_SINGLETON
    }
    jinit_AndroidSystemProperties_1(l_context) {
        this.jinit_JObject_0()
        this.initFields_AndroidSystemProperties()
        return this
    }
    getDeviceId_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    getDeviceSoftwareVersion_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getLine1Number_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getNetworkCountryIso_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getNetworkOperator_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getNetworkOperatorName_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getSimCountryIso_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getSimOperator_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getSimOperatorName_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getSimSerialNumber_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getSubscriberId_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getVoiceMailAlphaTag_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getVoiceMailNumber_0() {
        return this.f_commonStrings.f_DISABLE
    }
    getNetworkType_0() {
        return JR.i32(-(1))
    }
    getPhoneType_0() {
        return JR.i32(-(1))
    }
    getBoard_0() {
        return Build.f_BOARD
    }
    getBrand_0() {
        return Build.f_BRAND
    }
    getDevice_0() {
        return Build.f_DEVICE
    }
    getFingerprint_0() {
        return Build.f_FINGERPRINT
    }
    getHost_0() {
        return Build.f_HOST
    }
    getId_0() {
        return Build.f_ID
    }
    getModel_0() {
        return Build.f_MODEL
    }
    getProduct_0() {
        return Build.f_PRODUCT
    }
    getTags_0() {
        return Build.f_TAGS
    }
    getTime_0() {
        return Build.f_TIME
    }
    getType_0() {
        return Build.f_TYPE
    }
    getUser_0() {
        return Build.f_USER
    }
}


