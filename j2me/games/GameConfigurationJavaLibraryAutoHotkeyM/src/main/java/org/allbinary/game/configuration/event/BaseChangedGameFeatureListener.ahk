; Generated Code Do Not Modify
; package org.allbinary.game.configuration.event

class BaseChangedGameFeatureListener extends JObject {
    static jinterfaces := " GameFeatureListenerInterface "
    f_logUtil := JNull
    f_gameFeatureUtil := JNull
    f_list := JNull
    f_changed := false

    initFields_BaseChangedGameFeatureListener() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameFeatureUtil := GameFeatureUtil.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_changed := true
    }

    jinit_BaseChangedGameFeatureListener_0() {
        this.jinit_JObject_0()
        this.initFields_BaseChangedGameFeatureListener()
        return this
    }
    onEvent_1(l_eventObject) {
        ForcedLogUtil.log_2(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED, this)
    }
    onGameFeatureChange_1(l_gameFeatureEvent) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_gameFeatureUtil.f_GAME_FEATURE_CHANGED).append_1(l_gameFeatureEvent.getWhatChanged_0()).toString_0(), this, this.f_gameFeatureUtil.f_ON_GAME_FEATURE_CHANGE)
        this.f_list.add_1(l_gameFeatureEvent.getGameOption_0())
        this.setChanged_1(true)
    }
    add_1(l_gameFeature) {
        this.f_list.add_1(l_gameFeature)
    }
    remove_1(l_gameFeature) {
        this.f_list.remove_1(l_gameFeature)
    }
    setChanged_1(l_initialized) {
        this.f_changed := l_initialized
        if ((!this.isChanged_0())) {
            this.f_list.clear_0()
        }
    }
    isChangedFeature_1(l_gameFeature) {
        l_isChanged := this.f_list.contains_1(l_gameFeature)
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("GameFeature: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_gameFeature))
        l_stringBuffer.append_1(" isFeature: ")
        l_stringBuffer.appendboolean_1(Features.getInstance_0().isFeature_1(l_gameFeature))
        l_stringBuffer.append_1(" isChanged: ")
        l_stringBuffer.appendboolean_1(l_isChanged)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "isChanged")
        return l_isChanged
    }
    isChanged_0() {
        return this.f_changed
    }
}


