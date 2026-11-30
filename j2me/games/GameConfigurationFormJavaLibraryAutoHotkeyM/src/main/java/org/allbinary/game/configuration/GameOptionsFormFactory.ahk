; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameOptionsFormFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameOptionsFormFactory")
            return
        GameOptionsFormFactory.f_instance := GameOptionsFormFactory().jinit_GameOptionsFormFactory_0()
    }

    initFields_GameOptionsFormFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GameOptionsFormFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameOptionsFormFactory()
        return this
    }
    static getInstance_0() {
        return GameOptionsFormFactory.f_instance
    }
    init_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor) {
        try {
            return GameOptionsForm().jinit_GameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
        } catch Any as jcaughtN75237e {
            jcaughtN75237 := JR.caught(jcaughtN75237e)
            if (JR.instanceOf(jcaughtN75237, "Exception")) {
                l_e := jcaughtN75237
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_INIT, l_e)
            return CommandForm.getNullCommandForm_0()
            } else {
                throw jcaughtN75237
            }
        }
    }
}


