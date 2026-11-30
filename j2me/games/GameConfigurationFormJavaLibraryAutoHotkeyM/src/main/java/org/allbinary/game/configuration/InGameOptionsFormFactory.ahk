; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class InGameOptionsFormFactory extends JObject {
    f_logUtil := JNull
    f_SINGLETON := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InGameOptionsFormFactory")
            return
        InGameOptionsFormFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_InGameOptionsFormFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_SINGLETON := CommandForm.getNullCommandForm_0()
    }

    jinit_InGameOptionsFormFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InGameOptionsFormFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(InGameOptionsFormFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            InGameOptionsFormFactory.f_instance := InGameOptionsFormFactory().jinit_InGameOptionsFormFactory_0()
        }
        return InGameOptionsFormFactory.f_instance
    }
    init_5(l_commandListener, l_initInterface, l_title, l_backgrounBasicColor, l_foregroundBasicColor) {
        try {
            if ((JR.eq(this.f_SINGLETON, CommandForm.getNullCommandForm_0()))) {
                l_initInterface.init_0()
                this.f_SINGLETON := InGameOptionsForm().jinit_InGameOptionsForm_4(l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor)
            }
        } catch Any as jcaughtN75715e {
            jcaughtN75715 := JR.caught(jcaughtN75715e)
            if (JR.instanceOf(jcaughtN75715, "Exception")) {
                l_e := jcaughtN75715
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN75715
            }
        }
    }
    get_0() {
        return this.f_SINGLETON
    }
}


