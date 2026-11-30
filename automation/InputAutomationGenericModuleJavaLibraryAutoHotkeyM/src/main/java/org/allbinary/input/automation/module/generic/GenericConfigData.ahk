; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic

class GenericConfigData extends JObject {
    static f_RELATIVE_PATH := "./"
    static f_CONFIG_PATH := "modules/configs/"
    static f_MODULE_RELATIVE_PATH := JNull
    static f_GAME_MODULE_RELATIVE_PATH := JNull
    static f_MMO_GAME_MODULE_RELATIVE_PATH := JNull
    static f_FREE_MMO_GAME_MODULE_RELATIVE_PATH := "free/"

    static __New() {
        if (this.Prototype.__Class != "GenericConfigData")
            return
        GenericConfigData.f_MODULE_RELATIVE_PATH := ((GenericConfigData.f_RELATIVE_PATH . GenericConfigData.f_CONFIG_PATH) . "allbinary/input/automation/module/")
        GenericConfigData.f_GAME_MODULE_RELATIVE_PATH := (GenericConfigData.f_MODULE_RELATIVE_PATH . "game/")
        GenericConfigData.f_MMO_GAME_MODULE_RELATIVE_PATH := (GenericConfigData.f_GAME_MODULE_RELATIVE_PATH . "mmog/")
    }

    initFields_GenericConfigData() {
    }
    jinit_GenericConfigData_0() {
        this.jinit_JObject_0()
        this.initFields_GenericConfigData()
        return this
    }
}


