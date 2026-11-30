; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing

class StoreAppClientInformation extends AbeClientInformation {
    static jinterfaces := " LongArrayIdentifierInterface "
    f_longArrayIdentifier := JNull

    initFields_StoreAppClientInformation() {
    }
    jinit_StoreAppClientInformation_5(l_name, l_version, l_specialName, l_shortName, l_longArrayIdentifier) {
        this.jinit_AbeClientInformation_4(l_name, l_version, l_specialName, l_shortName)
        this.initFields_StoreAppClientInformation()
        this.f_longArrayIdentifier := l_longArrayIdentifier
        return this
    }
    getLongArrayIdentifier_0() {
        return this.f_longArrayIdentifier
    }
}


