; Generated Code Do Not Modify
; package org.allbinary

class AllBinaryAndroidGameInitializationUtil extends JObject {

    initFields_AllBinaryAndroidGameInitializationUtil() {
    }

    jinit_AllBinaryAndroidGameInitializationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryAndroidGameInitializationUtil()
        return this
    }
    static init_0() {
        l_resourceUtil := ResourceUtil.getInstance_0()
        l_androidResources := AndroidResources.getInstance_0()
        l_licenseInitInfoUtil := LicenseInitInfoUtil.getInstance_0()
        l_resourceUtil.addResource_2(l_licenseInitInfoUtil.f_INITFILENAME, JInteger.valueOf_1(l_androidResources.f_raw.f_licenseinitdata))
        l_resourceUtil.addResource_2(PartnerIdentifierFileUtil.getInstance_0().f_FILE_NAME, JInteger.valueOf_1(l_androidResources.f_raw.f_partner))
        l_resourceUtil.addResource_2(l_licenseInitInfoUtil.f_ABOUT, JInteger.valueOf_1(l_androidResources.f_raw.f_about))
    }
}


