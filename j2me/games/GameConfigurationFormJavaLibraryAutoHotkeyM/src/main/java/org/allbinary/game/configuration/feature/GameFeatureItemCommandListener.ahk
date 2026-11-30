; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class GameFeatureItemCommandListener extends JObject {
    static jinterfaces := " ItemCommandListener "
    f_logUtil := JNull
    f_gameOptionsForm := JNull

    initFields_GameFeatureItemCommandListener() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GameFeatureItemCommandListener_1(l_gameOptionsForm) {
        this.jinit_JObject_0()
        this.initFields_GameFeatureItemCommandListener()
        this.f_gameOptionsForm := l_gameOptionsForm
        return this
    }
    commandAction_2(l_command, l_item) {
        try {
            l_itemLabel := l_item.getLabel_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_ITEM_LABEL).append_1(l_itemLabel).toString_0(), this, MidletStrings.getInstance_0().f_COMMAND_ACTION)
            if (JR.instanceOf(l_item, "GameConfigurationGauge")) {
                GameConfigurationUtil.getInstance_0().change_2(this.f_gameOptionsForm, l_item)
            }
        } catch Any as jcaughtN77252e {
            jcaughtN77252 := JR.caught(jcaughtN77252e)
            if (JR.instanceOf(jcaughtN77252, "Exception")) {
                l_e := jcaughtN77252
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, MidletStrings.getInstance_0().f_COMMAND_ACTION, l_e)
            } else {
                throw jcaughtN77252
            }
        }
    }
}


