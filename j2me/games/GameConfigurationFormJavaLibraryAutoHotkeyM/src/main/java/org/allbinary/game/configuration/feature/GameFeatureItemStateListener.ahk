; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class GameFeatureItemStateListener extends JObject {
    static jinterfaces := " ItemStateListener "
    f_logUtil := JNull
    f_gameOptionsForm := JNull
    static f_toggleList := JNull

    static __New() {
        if (this.Prototype.__Class != "GameFeatureItemStateListener")
            return
        GameFeatureItemStateListener.f_toggleList := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    initFields_GameFeatureItemStateListener() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GameFeatureItemStateListener_1(l_gameOptionsForm) {
        this.jinit_JObject_0()
        this.initFields_GameFeatureItemStateListener()
        this.f_gameOptionsForm := l_gameOptionsForm
        l_gameFeatureFactory := GameFeatureFactory.getInstance_0()
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_ARTIFICIAL_INTELLEGENCE_PROCESSOR)
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_DAMAGE_FLOATERS)
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_DROPPED_ITEMS)
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_GAME_INPUT_LAYER_PROCESSOR)
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_HEALTH_BARS)
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_SOUND)
        GameFeatureItemStateListener.add_1(l_gameFeatureFactory.f_TICKABLE_LAYER_PROCESSOR)
        return this
    }
    static add_1(l_gameFeature) {
        if ((!GameFeatureItemStateListener.f_toggleList.contains_1(l_gameFeature))) {
            GameFeatureItemStateListener.f_toggleList.add_1(l_gameFeature)
        }
    }
    itemStateChanged_1(l_item) {
        try {
            l_itemLabel := l_item.getLabel_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_ITEM_LABEL).append_1(l_itemLabel).toString_0(), this, "itemStateChanged")
            if (JR.instanceOf(l_item, "GameConfigurationGauge")) {
                GameConfigurationUtil.getInstance_0().change_2(this.f_gameOptionsForm, l_item)
            } else if (JR.instanceOf(l_item, "ChoiceGroup")) {
                l_gameFeatureUtil := GameFeatureUtil.getInstance_0()
                if (l_gameFeatureUtil.isExclusive_1(l_itemLabel)) {
                    l_gameFeatureUtil.updateExclusiveForChoiceGroup_1(l_item)
                } else {
                    l_gameFeatureUtil.updateMultiple_1(l_item)
                }
            }
        } catch Any as jcaughtN80212e {
            jcaughtN80212 := JR.caught(jcaughtN80212e)
            if (JR.instanceOf(jcaughtN80212, "Exception")) {
                l_e := jcaughtN80212
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "itemStateChanged", l_e)
            } else {
                throw jcaughtN80212
            }
        }
    }
}


