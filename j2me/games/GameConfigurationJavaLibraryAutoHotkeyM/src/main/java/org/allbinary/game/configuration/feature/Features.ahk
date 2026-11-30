; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class Features extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_list := JNull
    f_defaultList := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "Features")
            return
        Features.f_SINGLETON := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_Features() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    static getInstance_0() {
        if ((JR.eq(Features.f_SINGLETON, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            Features.f_SINGLETON := Features().jinit_Features_0()
        }
        return Features.f_SINGLETON
    }
    jinit_Features_0() {
        this.jinit_JObject_0()
        this.initFields_Features()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_defaultList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.init_0()
        return this
    }
    addDefault_1(l_gameFeature) {
        this.add_1(l_gameFeature)
        if ((!this.f_defaultList.contains_1(l_gameFeature))) {
            this.f_defaultList.add_1(l_gameFeature)
        }
    }
    add_1(l_gameFeature) {
        if ((!this.f_list.contains_1(l_gameFeature))) {
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(l_gameFeature.toString_0()).toString_0(), this, this.f_commonStrings.f_ADD)
            this.f_list.add_1(l_gameFeature)
            GameFeatureEventHandler.getInstance_0().fireEvent_1(GameFeatureEvent().jinit_GameFeatureEvent_2(l_gameFeature, l_gameFeature.toString_0()))
        }
    }
    removeDefault_1(l_gameFeature) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1(l_gameFeature.toString_0()).toString_0(), this, "removeDefault")
        this.remove_1(l_gameFeature)
        this.f_defaultList.remove_1(l_gameFeature)
    }
    remove_1(l_gameFeature) {
        if (this.f_list.contains_1(l_gameFeature)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_REMOVE)
            this.f_list.remove_1(l_gameFeature)
            GameFeatureEventHandler.getInstance_0().fireEvent_1(GameFeatureEvent().jinit_GameFeatureEvent_2(l_gameFeature, l_gameFeature.toString_0()))
        }
    }
    init_0() {
        try {
            l_gameFeatureFactory := GameFeatureFactory.getInstance_0()
            l_inputFeatureFactory := InputFeatureFactory.getInstance_0()
            l_sensorFeatureFactory := SensorFeatureFactory.getInstance_0()
            l_touchFeatureFactory := TouchFeatureFactory.getInstance_0()
            this.addDefault_1(l_gameFeatureFactory.f_ARTIFICIAL_INTELLEGENCE_PROCESSOR)
            this.addDefault_1(l_gameFeatureFactory.f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
            this.addDefault_1(l_gameFeatureFactory.f_GAME_INPUT_LAYER_PROCESSOR)
            this.addDefault_1(l_gameFeatureFactory.f_TICKABLE_LAYER_PROCESSOR)
            this.addDefault_1(l_inputFeatureFactory.f_MULTI_KEY_PRESS)
            this.addDefault_1(l_inputFeatureFactory.f_REMOVE_DUPLICATE_KEY_PRESSES)
            this.addDefault_1(l_gameFeatureFactory.f_SCREEN_SHAKE)
            this.addDefault_1(l_gameFeatureFactory.f_POST_IMAGE_LOADING_MODIFICATION)
            l_operatingSystemInterface := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
            if (l_operatingSystemInterface.isOverScan_0()) {
                this.addDefault_1(l_sensorFeatureFactory.f_NO_ORIENTATION)
                this.addDefault_1(l_touchFeatureFactory.f_HIDE_SCREEN_BUTTONS)
            } else {
                this.addDefault_1(l_sensorFeatureFactory.f_ORIENTATION_SENSORS)
                this.addDefault_1(l_touchFeatureFactory.f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)
            }
            this.addDefault_1(l_touchFeatureFactory.f_TOUCH_ENABLED)
            this.addDefault_1(MainFeatureFactory.getInstance_0().f_FULL_SCREEN)
            this.addDefault_1(MainFeatureFactory.getInstance_0().f_LOAD_ONDEMAND)
        } catch Any as jcaughtN71031e {
            jcaughtN71031 := JR.caught(jcaughtN71031e)
            if (JR.instanceOf(jcaughtN71031, "Exception")) {
                l_e := jcaughtN71031
            PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN71031
            }
        }
    }
    isDefault_1(l_gameFeature) {
        return this.f_defaultList.contains_1(l_gameFeature)
    }
    isFeature_1(l_gameFeature) {
        return this.f_list.contains_1(l_gameFeature)
    }
    toggle_1(l_gameFeature) {
        if (this.isFeature_1(l_gameFeature)) {
            this.remove_1(l_gameFeature)
        } else {
            this.add_1(l_gameFeature)
        }
    }
}


