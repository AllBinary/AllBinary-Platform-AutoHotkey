; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class AbeClientLicense extends JObject {
    static jinterfaces := " AbeLicenseInterface "
    f_hashtable := JNull
    f_id := JNull
    f_servers := JNull
    f_special := JNull
    f_licenseType := JNull

    initFields_AbeClientLicense() {
    }
    jinit_AbeClientLicense_1(l_hashtable) {
        this.jinit_JObject_0()
        this.initFields_AbeClientLicense()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        l_abeClientInformationData := AbeClientInformationData.getInstance_0()
        l_keyValue := l_hashtable.get_1(l_abeClientInformationData.f_KEY)
        if ((l_keyValue != JNull)) {
            if (JR.instanceOf(l_keyValue, "JString")) {
                this.f_hashtable.put_2(l_abeClientInformationData.f_KEY, l_keyValue)
            }
        }
        this.f_id := l_hashtable.get_1(l_abeClientInformationData.f_LICENSEID)
        l_vector := l_hashtable.get_1(l_abeClientInformationData.f_LICENSESERVERS)
        this.f_servers := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN69130 := true
        while ((jforN69130 ? (jforN69130 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            this.f_servers.add_1(l_vector.get_1(l_index))
        }
        l_stringUtil := StringUtil.getInstance_0()
        this.setSpecial_1(l_stringUtil.getNonNull_1(l_hashtable.get_1(l_abeClientInformationData.f_SPECIAL)))
        l_licenseTypeString := l_stringUtil.getNonNull_1(l_hashtable.get_1(l_abeClientInformationData.f_LICENSE_TYPE))
        this.f_licenseType := LicenseTypeFactory.getInstance_0().getInstance_1(l_licenseTypeString)
        return this
    }
    static hasRequiredKeys_1(l_resultHashtable) {
        l_abeClientInformationData := AbeClientInformationData.getInstance_0()
        if ((((l_resultHashtable.containsKey_1(l_abeClientInformationData.f_LICENSEID) && l_resultHashtable.containsKey_1(l_abeClientInformationData.f_LICENSESERVERS)) && l_resultHashtable.containsKey_1(l_abeClientInformationData.f_KEY)) && l_resultHashtable.containsKey_1(l_abeClientInformationData.f_LICENSE_TYPE))) {
            return true
        } else {
            return false
        }
    }
    hasKey_0() {
        return this.isValid_0()
    }
    getKey_1(l_keyName) {
        return this.f_hashtable.get_1(l_keyName)
    }
    getLicenseId_0() {
        return this.f_id
    }
    getServers_0() {
        return this.f_servers
    }
    isValid_0() {
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isEmpty_1(this.getKey_1(AbeClientInformationData.getInstance_0().f_KEY)))) {
            return true
        }
        return false
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_BREAK := "<br/>"
        l_stringBuffer.append_1("License Id: ")
        l_stringBuffer.append_1(this.getLicenseId_0())
        l_stringBuffer.append_1(l_BREAK)
        l_stringBuffer.append_1("Is Valid: ")
        l_stringBuffer.appendboolean_1(this.isValid_0())
        l_stringBuffer.append_1(l_BREAK)
        l_stringBuffer.append_1("Keys: ")
        l_stringBuffer.append_1(this.f_hashtable.toString_0())
        l_stringBuffer.append_1(l_BREAK)
        l_serverVector := this.getServers_0()
        l_size := l_serverVector.size_0()
        l_index := 0
        jforN70753 := true
        while ((jforN70753 ? (jforN70753 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextServerString := l_serverVector.get_1(l_index)
            l_stringBuffer.append_1("Server: ")
            l_stringBuffer.append_1(l_nextServerString)
            l_stringBuffer.append_1(l_BREAK)
        }
        return l_stringBuffer.toString_0()
    }
    setSpecial_1(l_special) {
        this.f_special := l_special
    }
    getSpecial_0() {
        return this.f_special
    }
    getLicenseType_0() {
        return this.f_licenseType
    }
}


