; Generated Code Do Not Modify
; package org.allbinary.business.init.db

class InitDbHelperFactory extends JObject {
    static f_CLASSNAME := "org.allbinary.business.installer.InitDbCrypted"

    initFields_InitDbHelperFactory() {
    }
    jinit_InitDbHelperFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InitDbHelperFactory()
        return this
    }
    static getInstance_2(l_abeClientInformation, l_databaseConnectionInfoInterface) {
        l_params := JR.newArray(1, JNull)
        l_classes := JR.newArray(1, JNull)
        l_classes[1] := DatabaseConnectionInfoInterface
        l_params[1] := l_databaseConnectionInfoInterface
        l_anyType := AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, InitDbHelperFactory.f_CLASSNAME, l_classes, l_params)
        return l_anyType
    }
    static getInstance_1(l_abeClientInformation) {
        l_anyType := AbeFactory.getInstance_0().getInstance_4(l_abeClientInformation, InitDbHelperFactory.f_CLASSNAME, JNull, JNull)
        return l_anyType
    }
}


