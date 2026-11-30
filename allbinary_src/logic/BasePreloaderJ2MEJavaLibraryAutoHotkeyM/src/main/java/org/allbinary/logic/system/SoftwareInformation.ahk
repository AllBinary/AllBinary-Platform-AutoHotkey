; Generated Code Do Not Modify
; package org.allbinary.logic.system

class SoftwareInformation extends JObject {
    f_name := JNull
    f_shortName := JNull
    f_version := JNull

    initFields_SoftwareInformation() {
    }
    jinit_SoftwareInformation_3(l_name, l_version, l_shortName) {
        this.jinit_JObject_0()
        this.initFields_SoftwareInformation()
        this.f_name := l_name
        this.f_version := l_version
        this.f_shortName := StringMaker().jinit_StringMaker_0().append_1(l_shortName).append_1(KotlinUtil.getShortName_0()).toString_0()
        return this
    }
    getName_0() {
        return this.f_name
    }
    getVersion_0() {
        return this.f_version
    }
    toShortString_0() {
        return this.f_shortName
    }
    toString_0() {
        l_NAME := "Name: "
        l_VERSION := "Version: "
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_NAME)
        l_stringBuffer.append_1(this.getName_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(l_VERSION)
        l_stringBuffer.append_1(this.getVersion_0())
        return l_stringBuffer.toString_0()
    }
}


