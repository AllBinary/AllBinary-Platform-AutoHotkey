; Generated Code Do Not Modify
; package org.allbinary.game.midlet

class LicenseLoadingTypeFactory extends JObject {
    f_INITIAL_LOADING := JNull
    f_GAME_START := JNull
    f_LOGIN := JNull
    f_OTHER := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LicenseLoadingTypeFactory")
            return
        LicenseLoadingTypeFactory.f_instance := LicenseLoadingTypeFactory().jinit_LicenseLoadingTypeFactory_0()
    }

    initFields_LicenseLoadingTypeFactory() {
        this.f_INITIAL_LOADING := LicenseLoadingType().jinit_LicenseLoadingType_1("Initial Loading")
        this.f_GAME_START := LicenseLoadingType().jinit_LicenseLoadingType_1("Game Start")
        this.f_LOGIN := LicenseLoadingType().jinit_LicenseLoadingType_1("Login")
        this.f_OTHER := LicenseLoadingType().jinit_LicenseLoadingType_1("Other/Usually The First Non Demo Level")
    }

    jinit_LicenseLoadingTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LicenseLoadingTypeFactory()
        return this
    }
    static getIntance_0() {
        return LicenseLoadingTypeFactory.f_instance
    }
}


