; Generated Code Do Not Modify
; package org.allbinary.media.audio

class AllBinaryMediaManager extends JObject {
    static f_THIS := "AllBinaryMediaManagerHTML5"

    initFields_AllBinaryMediaManager() {
    }
    jinit_AllBinaryMediaManager_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryMediaManager()
        return this
    }
    static isMuted_0() {
        return false
    }
    static setMuted_1(l_aMuted) {
    }
    static update_0() {
        return true
    }
    static init_1(l_soundsFactoryInterface) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonString := CommonStrings.getInstance_0()
        l_logUtil.putF_3(l_commonString.f_START, AllBinaryMediaManager.f_THIS, l_commonString.f_INIT)
        ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Media Manager")
        Sounds().jinit_Sounds_1(l_soundsFactoryInterface).init_0()
    }
    static shutdown_1(l_soundsFactoryInterface) {
        Sounds().jinit_Sounds_1(l_soundsFactoryInterface).stopAll_0()
        Sounds().jinit_Sounds_1(l_soundsFactoryInterface).closeAll_0()
        TsUtil.getInstance_0().gc_0()
    }
    static createPlayer_1(l_resource) {
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_SOUND)) {
            if ((TsUtil.getInstance_0().compareTo_2(l_resource, Manager.f_TONE_DEVICE_LOCATOR) == 0)) {
                return Manager.createPlayer_1(l_resource)
            } else {
                return Manager.createPlayer_1(l_resource.substring_2(0, JR.i32(l_resource.length_0() - 4)))
            }
        } else {
            return NoPlayer.f_NO_PLAYER
        }
    }
    static playTone_3(l_frequency, l_time, l_volume) {
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_SOUND)) {
            Manager.playTone_3(l_frequency, l_time, l_volume)
        }
    }
}


