; Generated Code Do Not Modify
; package org.allbinary.business.advertisement

class GameAdStateFactory extends JObject {
    static jinterfaces := " GameAdStateFactoryInterface "
    f_gameAdStateArray := JNull
    f_gameAdState := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameAdStateFactory")
            return
        GameAdStateFactory.f_instance := GameAdStateFactory().jinit_GameAdStateFactory_0()
    }

    initFields_GameAdStateFactory() {
        this.f_gameAdStateArray := [GameAdState().jinit_GameAdState_1(AppNameLicensingAdConfiguration().jinit_AppNameLicensingAdConfiguration_0())]
        this.f_gameAdState := this.f_gameAdStateArray[1]
    }

    jinit_GameAdStateFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameAdStateFactory()
        return this
    }
    static getInstance_0() {
        return GameAdStateFactory.f_instance
    }
    getCurrentInstance_0() {
        return this.f_gameAdState
    }
    getInstanceForApp_1(l_softwareInformation) {
        this.f_gameAdState := this.f_gameAdStateArray[1]
        return this.f_gameAdStateArray[1]
    }
    isEnabled_0() {
        return false
    }
}


