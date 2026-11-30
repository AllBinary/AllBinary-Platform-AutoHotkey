; Generated Code Do Not Modify
; package org.allbinary.media.audio

class AllBinaryMediaManager extends JObject {
    static f_THIS := "AllBinaryMediaManagerAndroid"
    static f_mostUsedTotal := 0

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
        AllBinaryMediaManager.shutdown_1(l_soundsFactoryInterface)
        ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Media Manager")
        TsUtil.getInstance_0().gc_0()
        Sounds().jinit_Sounds_1(l_soundsFactoryInterface).init_0()
        l_logUtil.putF_3(l_commonString.f_END, AllBinaryMediaManager.f_THIS, l_commonString.f_INIT)
    }
    static shutdown_1(l_soundsFactoryInterface) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonString := CommonStrings.getInstance_0()
        l_logUtil.putF_3(l_commonString.f_START, AllBinaryMediaManager.f_THIS, "shutdown")
        if (l_soundsFactoryInterface.isInitialized_0()) {
            Sounds().jinit_Sounds_1(l_soundsFactoryInterface).stopAll_0()
            l_soundInterfaceArray := l_soundsFactoryInterface.getSoundInterfaceArray_0()
            l_player := JNull
            l_player2 := JNull
            l_androidMediaPlayerWrapper := JNull
            l_i := 0
            jforN76316 := true
            while ((jforN76316 ? (jforN76316 := false, true) : (l_i++, true)) && ((l_i < l_soundInterfaceArray.Length))) {
                if ((l_soundInterfaceArray[l_i + 1] != JNull)) {
                    l_player := l_soundInterfaceArray[l_i + 1].getPlayerP_0()
                    if ((l_player != JNull)) {
                        l_player2 := (l_player).getPlayerP_0()
                        if (JR.instanceOf(l_player2, "AndroidMediaPlayerWrapper")) {
                            l_androidMediaPlayerWrapper := l_player2
                            MediaPlayerUtil.getInstance_0().waitForMediaPlayer_1(l_androidMediaPlayerWrapper.getMediaPlayer_0())
                        } else {
                            throw JR.throwable(Exception().jinit_Exception_1(("Unknown Property Player: " . JR.getClass(l_player).getName_0())))
                        }
                    }
                }
            }
            Sounds().jinit_Sounds_1(l_soundsFactoryInterface).closeAll_0()
            TsUtil.getInstance_0().gc_0()
            l_soundsFactoryInterface.setInitialized_1(false)
            AllBinaryMediaManager.f_mostUsedTotal := 0
        }
        l_logUtil.putF_3(l_commonString.f_START, AllBinaryMediaManager.f_THIS, "shutdown")
    }
    static createPlayer_1(l_resource) {
        AllBinaryMediaManager.f_mostUsedTotal++
        l_logUtil := LogUtil.getInstance_0()
        if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_SOUND)) {
            try {
                return AndroidMediaPlayerWrapper().jinit_AndroidMediaPlayerWrapper_1(l_resource)
            } catch Any as jcaughtN77142e {
                jcaughtN77142 := JR.caught(jcaughtN77142e)
                if (JR.instanceOf(jcaughtN77142, "Exception")) {
                    l_e := jcaughtN77142
                l_logUtil.put_4((("Could not create AndroidMediaPlayerWrapper using NoPlayer at " . CommonLabels.getInstance_0().f_TOTAL_LABEL) . JR.str(AllBinaryMediaManager.f_mostUsedTotal)), AllBinaryMediaManager.f_THIS, "createPlayer", l_e)
                return NoPlayer.f_NO_PLAYER
                } else {
                    throw jcaughtN77142
                }
            }
        } else {
            return NoPlayer.f_NO_PLAYER
        }
    }
    static createPlayerFromInputStream_2(l_stream, l_type) {
        throw JR.throwable(MediaException().jinit_MediaException_1("No Input Stream Player"))
    }
    static playTone_3(l_frequency, l_time, l_volume) {
        throw JR.throwable(MediaException().jinit_MediaException_1("No Tone Player"))
    }
    static isInitialized_0() {
        return true
    }
}


