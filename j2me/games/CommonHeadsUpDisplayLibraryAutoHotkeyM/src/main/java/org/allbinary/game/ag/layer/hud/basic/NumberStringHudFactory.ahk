; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic

class NumberStringHudFactory extends JObject {
    f_NULL_NUMBER_STRING_HUD := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "NumberStringHudFactory")
            return
        NumberStringHudFactory.f_instance := NullUtil.getInstance_0()
    }

    initFields_NumberStringHudFactory() {
        this.f_NULL_NUMBER_STRING_HUD := this.createHud_0()
    }

    jinit_NumberStringHudFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NumberStringHudFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(NumberStringHudFactory.f_instance, NullUtil.getInstance_0()))) {
            NumberStringHudFactory.f_instance := NumberStringHudFactory().jinit_NumberStringHudFactory_0()
        }
        return NumberStringHudFactory.f_instance
    }
    createHud_0() {
        try {
            return NumberStringHud().jinit_NumberStringHud_6(StringUtil.getInstance_0().f_EMPTY_STRING, 9, BasicHudFactory.getInstance_0().f_ABSOLUTE, 1, 0, BasicColorFactory.getInstance_0().f_NULL_COLOR)
        } catch Any as jcaughtN69437e {
            jcaughtN69437 := JR.caught(jcaughtN69437e)
            if (JR.instanceOf(jcaughtN69437, "Exception")) {
                l_e := jcaughtN69437
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_CONSTRUCTOR, l_e)
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN69437
            }
        }
    }
}


